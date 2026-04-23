#!/usr/bin/env python3
import rospy
import os
import tf
import numpy as np
import matplotlib.pyplot as plt
from geometry_msgs.msg import Twist
from control_msgs.msg import FollowJointTrajectoryActionGoal, FollowJointTrajectoryGoal
from trajectory_msgs.msg import JointTrajectory, JointTrajectoryPoint
from nav_msgs.msg import Odometry
from math import pi, sqrt, atan2, tan
from os import system, name
import time
import re
import glob
import subprocess
import fileinput
import sys
import argparse
import random
import matplotlib.animation as animation
from datetime import datetime
from matplotlib.collections import PatchCollection, LineCollection
from matplotlib.patches import Rectangle
from itertools import product
from utils.astar import Astar
from utils.utils import plot_a_car, get_discretized_thetas, round_theta, same_point
import cv2
from std_msgs.msg import String
from sensor_msgs.msg import Image
from cv_bridge import CvBridge, CvBridgeError
import shutil
import copy
import moveit_commander
from utils.grid import Grid
from utils.car import SimpleCar
from utils.environment import Environment
from utils.dubins_path import DubinsPath
from utils.astar import Astar
from utils.utils import plot_a_car, get_discretized_thetas, round_theta, same_point
# Import here the packages used in your codes

""" ----------------------------------------------------------------------------------
Mission planner for Autonomos robots: TTK4192,NTNU. 
Date:20.03.23
characteristics: AI planning,GNC, hybrid A*, ROS.
robot: Turtlebot3
version: 1.1
""" 


# 1) Program here your AI planner 
def run_stp_temporal_planner(domain, problem, planner_root, activate_path, existing_plan_file=None):
    """
    Run the STP planner, unless an already computed plan file is provided.

    Returns:
        (planning_time, plan_file)
        planning_time = 0.0 if an existing plan is used
    """

    # use precomputed plan
    if existing_plan_file is not None:
        if os.path.isfile(existing_plan_file):
            print("Using existing plan file:", existing_plan_file)
            return 0.0, existing_plan_file
        else:
            print("Existing plan file not found:", existing_plan_file)
            return None, None

    print(" ---Executing STP temporal planner --- ")

    if not os.path.isfile(activate_path):
        print("Activate script not found:", activate_path)
        return None, None

    cmd = (
        'source "{}" && '
        'cd "{}" && '
        'python2.7 bin/plan.py stp-2 "{}" "{}"'
    ).format(activate_path, planner_root, domain, problem)

    print("Running command:")
    print(cmd)

    t0 = time.time()
    result = subprocess.run(["bash", "-lc", cmd])
    planning_time = time.time() - t0

    print("Planning calculation time: {:.3f} s".format(planning_time))

    if result.returncode != 0:
        print("Planner execution failed with exit code:", result.returncode)
        return None, None

    plan_file = find_latest_plan_file(planner_root)
    if plan_file is None:
        print("No plan file found after planner execution.")
        return None, None

    return planning_time, plan_file

def read_stp_plan(plan_file):
    plan_general = []

    with open(plan_file, "r") as f:
        for line in f:
            line = line.strip()

            if line == "":
                continue
            if line.startswith(";"):
                continue

            # Example:
            # 0.000: (move_robot turtlebot0 waypoint2 waypoint4 r24) [10.4444]
            match = re.search(r"\((.*?)\)", line)
            if match:
                action_str = match.group(1).strip()
                plan_general.append(action_str)

    return plan_general


def find_latest_plan_file(planner_root):
    plan_files = glob.glob(os.path.join(planner_root, "tmp_sas_plan.*"))
    if len(plan_files) == 0:
        return None
    plan_files.sort(key=os.path.getmtime)
    return plan_files[-1]

"""
Graph plan ---------------------------------------------------------------------------
"""
class GraphPlan(object):
    def __init__(self, domain, problem):
        self.independentActions = []
        self.noGoods = []
        self.graph = []

    def graphPlan(self):
        # initialization
        initState = self.initialState

    def extract(self, Graph, subGoals, level):

        if level == 0:
            return []
        if subGoals in self.noGoods[level]:
            return None
        plan = self.gpSearch(Graph, subGoals, [], level)
        if plan is not None:
            return plan
        self.noGoods[level].append([subGoals])
        return None


#2) GNC module (path-followig and PID controller for the robot)
"""  Robot GNC module ----------------------------------------------------------------------
"""
class PID:
    """
    Discrete PID control
    """
    def __init__(self, P=0.0, I=0.0, D=0.0, Derivator=0, Integrator=0, Integrator_max=10, Integrator_min=-10):
        self.Kp = P
        self.Ki = I
        self.Kd = D
        self.Derivator = Derivator
        self.Integrator = Integrator
        self.Integrator_max = Integrator_max
        self.Integrator_min = Integrator_min
        self.set_point = 0.0
        self.error = 0.0

    def update(self, current_value):
        PI = 3.1415926535897
        self.error = self.set_point - current_value
        if self.error > pi:  # specific design for circular situation
            self.error = self.error - 2*pi
        elif self.error < -pi:
            self.error = self.error + 2*pi
        self.P_value = self.Kp * self.error
        self.D_value = self.Kd * ( self.error - self.Derivator)
        self.Derivator = self.error
        self.Integrator = self.Integrator + self.error
        if self.Integrator > self.Integrator_max:
            self.Integrator = self.Integrator_max
        elif self.Integrator < self.Integrator_min:
            self.Integrator = self.Integrator_min
        self.I_value = self.Integrator * self.Ki
        PID = self.P_value + self.I_value + self.D_value
        return PID

    def setPoint(self, set_point):
        self.set_point = set_point
        self.Derivator = 0
        self.Integrator = 0

    def setPID(self, set_P=0.0, set_I=0.0, set_D=0.0):
        self.Kp = set_P
        self.Ki = set_I
        self.Kd = set_D

class turtlebot_move():
    """
    Path-following module
    """
    def __init__(self):
        rospy.init_node('turtlebot_move', anonymous=False)
        rospy.loginfo("Press CTRL + C to terminate")
        rospy.on_shutdown(self.stop)

        self.x = 0.0
        self.y = 0.0
        self.theta = 0.0
        self.pid_theta = PID(0,0,0)  # initialization

        self.odom_sub = rospy.Subscriber("odom", Odometry, self.odom_callback) # subscribing to the odometer
        self.vel_pub = rospy.Publisher('cmd_vel', Twist, queue_size=10)        # reading vehicle speed
        self.vel = Twist()
        self.rate = rospy.Rate(10)
        self.counter = 0
        self.trajectory = list()

        # track a sequence of waypoints
        for point in WAYPOINTS:
            rospy.loginfo("point %s", point)
            self.move_to_point(point[0], point[1])
            # rospy.sleep(1)
        self.stop()
        rospy.logwarn("Action done.")

        # plot trajectory
        data = np.array(self.trajectory)
        np.savetxt('trajectory.csv', data, fmt='%f', delimiter=',')
        plt.plot(data[:,0],data[:,1])
        plt.show()


    def move_to_point(self, x, y):
        # Here must be improved the path-following ---
        # Compute orientation for angular vel and direction vector for linear velocity

        diff_x = x - self.x
        diff_y = y - self.y
        direction_vector = np.array([diff_x, diff_y])
        direction_vector = direction_vector/sqrt(diff_x*diff_x + diff_y*diff_y)  # normalization
        theta = atan2(diff_y, diff_x)

        # We should adopt different parameters for different kinds of movement
        self.pid_theta.setPID(1, 0, 0)     # P control while steering
        self.pid_theta.setPoint(theta)
        rospy.logwarn("### PID: set target theta = " + str(theta) + " ###")

        
        # Adjust orientation first
        while not rospy.is_shutdown():
            angular = self.pid_theta.update(self.theta)
            if abs(angular) > 0.2:
                angular = angular/abs(angular)*0.2
            if abs(angular) < 0.01:
                break
            self.vel.linear.x = 0
            self.vel.angular.z = angular
            self.vel_pub.publish(self.vel)
            # self.rate.sleep()

        # Have a rest
        self.stop()
        self.pid_theta.setPoint(theta)
        self.pid_theta.setPID(1, 0.02, 0.2)  # PID control while moving

        # Move to the target point
        while not rospy.is_shutdown():
            diff_x = x - self.x
            diff_y = y - self.y
            vector = np.array([diff_x, diff_y])
            linear = np.dot(vector, direction_vector) # projection
            if abs(linear) > 0.2:
                linear = linear/abs(linear)*0.2

            angular = self.pid_theta.update(self.theta)
            if abs(angular) > 0.2:
                angular = angular/abs(angular)*0.2

            if abs(linear) < 0.01 and abs(angular) < 0.01:
                break

            self.vel.linear.x = 3*linear   # Here can adjust speed
            self.vel.angular.z = angular
            self.vel_pub.publish(self.vel)
            self.rate.sleep()
        self.stop()
    def stop(self):
        self.vel.linear.x = 0
        self.vel.angular.z = 0
        self.vel_pub.publish(self.vel)
        # rospy.sleep(1)

    def odom_callback(self, msg):
        # Get (x, y, theta) specification from odometry topic
        quarternion = [msg.pose.pose.orientation.x,msg.pose.pose.orientation.y,\
                    msg.pose.pose.orientation.z, msg.pose.pose.orientation.w]
        (roll, pitch, yaw) = tf.transformations.euler_from_quaternion(quarternion)
        self.theta = yaw
        self.x = msg.pose.pose.position.x
        self.y = msg.pose.pose.position.y

        # Make messages saved and prompted in 5Hz rather than 100Hz
        self.counter += 1
        if self.counter == 20:
            self.counter = 0
            self.trajectory.append([self.x,self.y])
            #rospy.loginfo("odom: x=" + str(self.x) + ";  y=" + str(self.y) + ";  theta=" + str(self.theta))



# 3) Program here your path-finding algorithm
""" Hybrid A-star pathfinding --------------------------------------------------------------------
"""

class HybridAstar:
    """ Hybrid A* search procedure. """
    def __init__(self, car, grid, reverse, unit_theta=pi/12, dt=1e-2, check_dubins=1):
        self.car = car
        self.grid = grid
        self.reverse = reverse
        self.unit_theta = unit_theta
        self.dt = dt
        self.check_dubins = check_dubins

        self.start = self.car.start_pos
        self.goal = self.car.end_pos

        self.r = self.car.l / tan(self.car.max_phi)
        self.drive_steps = int(sqrt(2)*self.grid.cell_size/self.dt) + 1
        self.arc = self.drive_steps * self.dt
        self.phil = [-self.car.max_phi, -0.5*self.car.max_phi, 0, 0.5*self.car.max_phi, self.car.max_phi]
        self.ml = [1, -1]

        if reverse:
            self.comb = list(product(self.ml, self.phil))
        else:
            self.comb = list(product([1], self.phil))

        self.dubins = DubinsPath(self.car)
        self.astar = Astar(self.grid, self.goal[:2])
        
        self.w1 = 0.95 # weight for astar heuristic
        self.w2 = 0.05 # weight for simple heuristic
        self.w3 = 0.30 # weight for extra cost of steering angle change
        self.w4 = 0.10 # weight for extra cost of turning
        self.w5 = 2.00 # weight for extra cost of reversing

        self.thetas = get_discretized_thetas(self.unit_theta)
    
    def construct_node(self, pos):
        """ Create node for a pos. """

        theta = pos[2]
        pt = pos[:2]

        theta = round_theta(theta % (2*pi), self.thetas)
        
        cell_id = self.grid.to_cell_id(pt)
        grid_pos = cell_id + [theta]

        node = Node(grid_pos, pos)

        return node
    
    def simple_heuristic(self, pos):
        """ Heuristic by Manhattan distance. """

        return abs(self.goal[0]-pos[0]) + abs(self.goal[1]-pos[1])
        
    def astar_heuristic(self, pos):
        """ Heuristic by standard astar. """

        # h1 = self.astar.search_path(pos[:2]) * self.grid.cell_size
        # h2 = self.simple_heuristic(pos[:2])
        
        # return self.w1*h1 + self.w2*h2

        """Heuristic by standard astar (robust against unreachable 2D grid states)."""

        h1_cells = self.astar.search_path(pos[:2])
        h2 = self.simple_heuristic(pos[:2])

        # Wenn 2D-A* keinen Grid-Pfad findet, fallback statt Crash
        if h1_cells is None:
            return h2

        h1 = h1_cells * self.grid.cell_size
        return self.w1 * h1 + self.w2 * h2

    def get_children(self, node, heu, extra):
        """ Get successors from a state. """

        children = []
        for m, phi in self.comb:

            # don't go back
            if node.m and node.phi == phi and node.m*m == -1:
                continue

            if node.m and node.m == 1 and m == -1:
                continue

            pos = node.pos
            branch = [m, pos[:2]]

            for _ in range(self.drive_steps):
                pos = self.car.step(pos, phi, m)
                branch.append(pos[:2])

            # check safety of route-----------------------
            pos1 = node.pos if m == 1 else pos
            pos2 = pos if m == 1 else node.pos
            if phi == 0:
                safe = self.dubins.is_straight_route_safe(pos1, pos2)
            else:
                d, c, r = self.car.get_params(pos1, phi)
                safe = self.dubins.is_turning_route_safe(pos1, pos2, d, c, r)
            # --------------------------------------------
            
            if not safe:
                continue
            
            child = self.construct_node(pos)
            child.phi = phi
            child.m = m
            child.parent = node
            child.g = node.g + self.arc
            child.g_ = node.g_ + self.arc

            if extra:
                # extra cost for changing steering angle
                if phi != node.phi:
                    child.g += self.w3 * self.arc
                
                # extra cost for turning
                if phi != 0:
                    child.g += self.w4 * self.arc
                
                # extra cost for reverse
                if m == -1:
                    child.g += self.w5 * self.arc

            if heu == 0:
                child.f = child.g + self.simple_heuristic(child.pos)
            if heu == 1:
                child.f = child.g + self.astar_heuristic(child.pos)
            
            children.append([child, branch])

        return children
    
    def best_final_shot(self, open_, closed_, best, cost, d_route, n=10):
        """ Search best final shot in open set. """

        open_.sort(key=lambda x: x.f, reverse=False)

        for t in range(min(n, len(open_))):
            best_ = open_[t]
            print("get best")
            solutions_ = self.dubins.find_tangents(best_.pos, self.goal)
            d_route_, cost_, valid_ = self.dubins.best_tangent(solutions_)
            print("got valid")
            if valid_ and cost_ + best_.g_ < cost + best.g_:
                print("valid update")
                best = best_
                cost = cost_
                d_route = d_route_
        
        if best in open_:
            print("best in open")
            open_.remove(best)
            closed_.append(best)
        print("reutrn best")
        return best, cost, d_route
    
    def backtracking(self, node):
        """ Backtracking the path. """

        route = []
        while node.parent:
            print("add to path")
            route.append((node.pos, node.phi, node.m))
            node = node.parent
        print("return path")
        return list(reversed(route))
    
    def search_path(self, heu=1, extra=False):
        """ Hybrid A* pathfinding. """

        root = self.construct_node(self.start)
        root.g = float(0)
        root.g_ = float(0)
        
        if heu == 0:
            root.f = root.g + self.simple_heuristic(root.pos)
        if heu == 1:
            root.f = root.g + self.astar_heuristic(root.pos)

        closed_ = []
        open_ = [root]

        count = 0
        while open_:
            count += 1
            best = min(open_, key=lambda x: x.f)

            open_.remove(best)
            closed_.append(best)

            # check dubins path
            if count % self.check_dubins == 0:
                solutions = self.dubins.find_tangents(best.pos, self.goal)
                d_route, cost, valid = self.dubins.best_tangent(solutions)
                print("Check dubins path")
                if valid:
                    best, cost, d_route = self.best_final_shot(open_, closed_, best, cost, d_route)
                    route = self.backtracking(best) + d_route
                    print(len(route))
                    path = self.car.get_path(self.start, route)
                    print("got path")
                    cost += best.g_
                    print('Shortest path: {}'.format(round(cost, 2)))
                    print('Total iteration:', count)
                    
                    return path, closed_

            print("get children")
            children = self.get_children(best, heu, extra)
            print("got children")
            for child, branch in children:

                if child in closed_:
                    print("Child in closed")
                    continue

                if child not in open_:
                    print("Child not in open")
                    best.branches.append(branch)
                    open_.append(child)

                elif child.g < open_[open_.index(child)].g:
                    print("Heuristic update")

                    best.branches.append(branch)

                    c = open_[open_.index(child)]
                    p = c.parent
                    for b in p.branches:
                        if same_point(b[-1], c.pos[:2]):
                            p.branches.remove(b)
                            break
                    
                    open_.remove(child)
                    open_.append(child)
            
            # Debug info every 100 iterations    
            print("count", count)   
            if count % 100 == 0:
                print('Iteration: {}, open set: {}, closed set: {}'.format(count, len(open_), len(closed_)))#, end='\r')

        return None, None


def main_hybrid_a(heu,start_pos, end_pos,reverse, extra, grid_on):

    tc = map_grid()
    env = Environment(tc.obs)
    print("env")
    # CHANGE HERE: turtle bot params for gazebo simulation
    # length 0.3m, turning radius 0.15m ~ 0.3/tan(1.15) = 0.14m
    car = SimpleCar(env, start_pos, end_pos, l=0.3, max_phi=1.15)       # max_phi = atan(length/turning_radius)
    grid = Grid(env, cell_size=0.1)                       # smaller cell size

    ########### Show map every time, even if no path is found ############
    if True: 
        fig, ax = plt.subplots(figsize=(6,6))
        ax.set_xlim(0, env.lx)
        ax.set_ylim(0, env.ly)
        ax.set_aspect("equal")

        # obstacles
        for ob in env.obs:
            ax.add_patch(Rectangle((ob.x, ob.y), ob.w, ob.h, fc='gray', ec='k'))
        
        # start and end points
        ax.plot(start_pos[0], start_pos[1], 'ro', markersize=6, label='start')
        ax.plot(end_pos[0], end_pos[1], 'bx', markersize=6, label='goal')
        plt.legend()

        plt.show()

    ################### check if start and end pos is safe ###################
    if not car.is_pos_safe(start_pos):
        print("Start pose is not safe:", start_pos)
        return

    if not car.is_pos_safe(end_pos):
        print("Goal pose is not safe:", end_pos)
        return  
    ##########################################################################

    hastar = HybridAstar(car, grid, reverse)

    t = time.time()
    path, closed_ = hastar.search_path(heu, extra)
    print('Total time: {}s'.format(round(time.time()-t, 3)))

    if not path:
        print('No valid path!')
        return
    # a post-processing is required to have path list
    path = path[::5] + [path[-1]]
    branches = []
    bcolors = []
    for node in closed_:
        for b in node.branches:
            branches.append(b[1:])
            bcolors.append('y' if b[0] == 1 else 'b')

    xl, yl = [], []
    xl_np1,yl_np1=[],[]
    carl = []
    dt_s=int(1)  # samples only every 3rd step for gazebo simulator

    for i in range(len(path)):
        xl.append(path[i].pos[0])
        yl.append(path[i].pos[1])
        carl.append(path[i].model[0])
        if i==0 or i==len(path):
            xl_np1.append(path[i].pos[0])
            yl_np1.append(path[i].pos[1])            
        elif dt_s*i<len(path):
            xl_np1.append(path[i*dt_s].pos[0])
            yl_np1.append(path[i*dt_s].pos[1])      
    # defining way-points

    xl_np=np.array(xl_np1)
    yl_np=np.array(yl_np1)

    global WAYPOINTS
    WAYPOINTS=np.column_stack([xl_np,yl_np])
    for point in WAYPOINTS:
        print("waypoint {}", point)

    start_state = car.get_car_state(car.start_pos)
    end_state = car.get_car_state(car.end_pos)

    # plot and annimation
    fig, ax = plt.subplots(figsize=(6,6))
    ax.set_xlim(0, env.lx)
    ax.set_ylim(0, env.ly)
    ax.set_aspect("equal")

    if grid_on:
        ax.set_xticks(np.arange(0, env.lx, grid.cell_size))
        ax.set_yticks(np.arange(0, env.ly, grid.cell_size))
        ax.set_xticklabels([])
        ax.set_yticklabels([])
        ax.tick_params(length=0)
        plt.grid(which='both')
    else:
        ax.set_xticks([])
        ax.set_yticks([])
    
    for ob in env.obs:
        ax.add_patch(Rectangle((ob.x, ob.y), ob.w, ob.h, fc='gray', ec='k'))
    
    ax.plot(car.start_pos[0], car.start_pos[1], 'ro', markersize=6)
    ax = plot_a_car(ax, end_state.model)
    ax = plot_a_car(ax, start_state.model)

    _branches = LineCollection([], linewidth=1)
    ax.add_collection(_branches)

    _path, = ax.plot([], [], color='lime', linewidth=2)
    _carl = PatchCollection([])
    ax.add_collection(_carl)
    _path1, = ax.plot([], [], color='w', linewidth=2)
    _car = PatchCollection([])
    ax.add_collection(_car)
    
    frames = len(branches) + len(path) + 1

    def init():
        _branches.set_paths([])
        _path.set_data([], [])
        _carl.set_paths([])
        _path1.set_data([], [])
        _car.set_paths([])

        return _branches, _path, _carl, _path1, _car

    def animate(i):

        edgecolor = ['k']*5 + ['r']
        facecolor = ['y'] + ['k']*4 + ['r']

        if i < len(branches):
            _branches.set_paths(branches[:i+1])
            _branches.set_color(bcolors)
        
        else:
            _branches.set_paths(branches)

            j = i - len(branches)

            _path.set_data(xl[min(j, len(path)-1):], yl[min(j, len(path)-1):])

            sub_carl = carl[:min(j+1, len(path))]
            _carl.set_paths(sub_carl[::4])
            _carl.set_edgecolor('k')
            _carl.set_facecolor('m')
            _carl.set_alpha(0.1)
            _carl.set_zorder(3)

            _path1.set_data(xl[:min(j+1, len(path))], yl[:min(j+1, len(path))])
            _path1.set_zorder(3)

            _car.set_paths(path[min(j, len(path)-1)].model)
            _car.set_edgecolor(edgecolor)
            _car.set_facecolor(facecolor)
            _car.set_zorder(3)

        return _branches, _path, _carl, _path1, _car

    ani = animation.FuncAnimation(fig, animate, init_func=init, frames=frames,
                                  interval=50, repeat=True, blit=True)

    plt.show()


class Node:
    """ Hybrid A* tree node. """

    def __init__(self, grid_pos, pos):

        self.grid_pos = grid_pos
        self.pos = pos
        self.g = None
        self.g_ = None
        self.f = None
        self.parent = None
        self.phi = 0
        self.m = None
        self.branches = []

    def __eq__(self, other):

        return self.grid_pos == other.grid_pos
    
    def __hash__(self):

        return hash((self.grid_pos))
    
class map_grid:
    """ obstacle definition for gazebo environment (5.21m x 2.55m) """
    def __init__(self):
        # start and end positions
        self.start_pos2 = [1.7, 0.7, 0]  # default value
        self.end_pos2 = [1.8, 0.9, 0]    # default value
        
        # syntax self.obs = [[x, y, width, height]]
        self.obs = [

            # walls (only the ones inside the map)
            [0.0, 1.0, 0.5, 0.2],
            [3.3, 0.0, 1.91, 0.2],

            # obstacles
            [1.2, 1.65, 0.2, 0.4],   # obstacle 1 
            [2.3, 1.65, 0.4, 0.4],   # obstacle 2
            
            # equipments
            [3.11, 0.65, 0.5, 0.2],  # equipment 1
            [1.5, 0.65, 0.5, 0.2],   # equipment 2
            [3.66, 1.7, 0.4, 0.2]    # equipment 3
        ]


#4) Program here the turtlebot actions (based in your AI planner)
"""
Turtlebot 3 actions-------------------------------------------------------------------------
"""

class TakePhoto:
    def __init__(self):

        self.bridge = CvBridge()
        self.image_received = False

        # Connect image topic
        img_topic = "/camera/rgb/image_raw"
        self.image_sub = rospy.Subscriber(img_topic, Image, self.callback)
        # Allow up to one second to connection
        rospy.sleep(1)

    def callback(self, data):
        # Convert image to OpenCV format
        try:
            cv_image = self.bridge.imgmsg_to_cv2(data, "bgr8")

        except CvBridgeError as e:
            print(e)

        self.image_received = True
        self.image = cv_image

    def take_picture(self, img_title):
        # Added that image has to be received to be able to continue to taking the image
        while not self.image_received:
            time.sleep(0.1)

        if self.image_received:
            # Save an image
            cv2.imwrite(img_title, self.image)
            rospy.loginfo("Took image")
            return True
        else:
            return False
        
def taking_photo_exe():
    # Initialize
    camera = TakePhoto()

    # Default value is 'photo.jpg'
    now = datetime.now()
    dt_string = now.strftime("%d%m%Y_%H%M%S")
    img_title = rospy.get_param('~image_title', 'photo'+dt_string+'.jpg')
    time.sleep(2.0)
    if camera.take_picture(img_title):
        rospy.loginfo("Saved image " + img_title)
    else:
        rospy.loginfo("No images received")
	#eog photo.jpg
    # Sleep to give the last log messages time to be sent

	# saving photo in a desired directory
    file_source = '/home/missionplanning/catkin_ws/'
    file_destination = '/home/missionplanning/catkin_ws/src/assigment4_ttk4192/scripts'
    g='photo'+dt_string+'.jpg'

    shutil.move(file_source + g, file_destination)
    rospy.sleep(1)

def move_robot_waypoint0_waypoint1(waypoint0, waypoint1):
    # This function executes Move Robot from 1 to 2
    # This function uses hybrid A-star
    print("Computing hybrid A* path")
	
    p = argparse.ArgumentParser()
    p.add_argument('-heu', type=int, default=1, help='heuristic type')
    p.add_argument('-r', action='store_true', help='allow reverse or not')
    p.add_argument('-e', action='store_true', help='add extra cost or not')
    p.add_argument('-g', action='store_true', help='show grid or not')
    args = p.parse_args()
    start_pos = waypoint0
    end_pos = waypoint1
    main_hybrid_a(args.heu,start_pos,end_pos,args.r,args.e,args.g)
    print("Executing path following")
    turtlebot_move()

class OpenManipulatorX:
    def __init__(self):
        rospy.init_node('turtlebot_move', anonymous=False)
        print("init openmanx")
        arm_topic = "/arm_controller/follow_joint_trajectory/goal"
        self.arm_pub = rospy.Publisher(arm_topic, FollowJointTrajectoryActionGoal, queue_size=10)

        gripper_topic = "/gripper_controller/follow_joint_trajectory/goal"
        self.grip_pub = rospy.Publisher(gripper_topic, FollowJointTrajectoryActionGoal, queue_size=10)

        rospy.sleep(1)

    def move_arm(self, joints, time):
        msg = FollowJointTrajectoryActionGoal()

        goal = FollowJointTrajectoryGoal()

        goal.trajectory.header.stamp = rospy.Time.now()
        goal.trajectory.joint_names = ["joint1", "joint2", "joint3", "joint4"]

        point = JointTrajectoryPoint()
        point.positions = joints
        point.velocities = [0.0, 0.0, 0.0, 0.0]
        duration = time
        point.time_from_start = rospy.Duration(duration)

        goal.trajectory.points.append(point)

        msg.goal = goal
        msg.header.frame_id = "base_footprint"
        msg.header.stamp = rospy.Time.now()

        self.arm_pub.publish(msg)    
        rospy.sleep(duration*1.1)

    def move_gripper(self, grip, time):
        msg = FollowJointTrajectoryActionGoal()

        goal = FollowJointTrajectoryGoal()

        goal.trajectory.header.stamp = rospy.Time.now()
        goal.trajectory.joint_names = ["gripper"]

        point = JointTrajectoryPoint()
        point.positions = [grip]
        point.velocities = [0.0]
        point.time_from_start = rospy.Duration(time)

        goal.trajectory.points.append(point)

        msg.goal = goal
        msg.header.frame_id = "base_footprint"
        msg.header.stamp = rospy.Time.now()

        self.grip_pub.publish(msg)  

    def homing(self):
        joint_angles = [0.0, 0.0, 0.0, 0.0]
        path_time = 2.0
        joint_angles[0] = 0.0
        joint_angles[1] = -1.0
        joint_angles[2] = 0.3
        joint_angles[3] = 0.7 

        self.move_arm(joint_angles, path_time)
        self.move_gripper(0.05, 2.0)


    def pick(self):
        print("Pick up box.")
        self.arm_pose.pose.position.x += 0.15
        self.arm_pose.pose.position.z -= 0.15
        self.arm_pose.pose.orientation.x = 0.0
        self.arm_pose.pose.orientation.y = 0.0
        self.arm_pose.pose.orientation.z = 0.0
        self.arm_pose.pose.orientation.w = 1.0

        self.arm_group.set_pose_target(self.arm_pose)
        self.arm_group.go()

        self.gripper[0] = -0.01
        self.gripper_group.set_joint_value_target(self.gripper)
        self.gripper_group.go()

        self.arm_pose.pose.position.x -= 0.05
        self.arm_pose.pose.position.z += 0.1

        self.arm_group.set_pose_target(self.arm_pose)
        self.arm_group.go()

    def place(self):
        print("Place box to the left.")
        self.arm_pose.pose.position.x += 0.1
        self.arm_pose.pose.position.y += 0.1
        self.arm_pose.pose.position.z -= 0.1
        position = [self.arm_pose.pose.position.x, 
                    self.arm_pose.pose.position.y, 
                    self.arm_pose.pose.position.z]
        self.arm_group.set_position_target(position)
        self.arm_group.go()

        self.gripper[0] = 0.01
        self.gripper_group.set_joint_value_target(self.gripper)
        self.gripper_group.go()

    def init_manipulator_groups(self):
        moveit_commander.roscpp_initialize(sys.argv)

        group_name = "arm"
        self.arm_group = moveit_commander.MoveGroupCommander(group_name)
        self.arm_pose = self.arm_group.get_current_pose()
       
        group_name = "gripper"
        self.gripper_group = moveit_commander.MoveGroupCommander(group_name)
        self.gripper = self.gripper_group.get_current_joint_values()
        

def manipulate_open_manipulator_x():
    print("Executing manipulate a weight")
    manipulator = OpenManipulatorX()
    manipulator.homing()
    time.sleep(1)
    manipulator.init_manipulator_groups()
    manipulator.pick()
    manipulator.place()
    time.sleep(1)
    manipulator.homing()
    time.sleep(1)

def making_turn_exe():
    print("Executing Make a turn")
    time.sleep(1)
    #Starts a new node
    #rospy.init_node('turtlebot_move', anonymous=True)
    velocity_publisher = rospy.Publisher('cmd_vel', Twist, queue_size=10)
    vel_msg = Twist()

    # Receiveing the user's input
    print("Let's rotate your robot")
    #speed = input("Input your speed (degrees/sec):")
    #angle = input("Type your distance (degrees):")
    #clockwise = input("Clockwise?: ") #True or false

    speed = 5
    angle = 180
    clockwise = True

    #Converting from angles to radians
    angular_speed = speed*2*pi/360
    relative_angle = angle*2*pi/360

    #We wont use linear components
    vel_msg.linear.x=0
    vel_msg.linear.y=0
    vel_msg.linear.z=0
    vel_msg.angular.x = 0
    vel_msg.angular.y = 0

    # Checking if our movement is CW or CCW
    if clockwise:
        vel_msg.angular.z = -abs(angular_speed)
    else:
        vel_msg.angular.z = abs(angular_speed)
    # Setting the current time for distance calculus
    t0 = rospy.Time.now().to_sec()
    current_angle = 0   #should be from the odometer

    while(current_angle < relative_angle):
        velocity_publisher.publish(vel_msg)
        t1 = rospy.Time.now().to_sec()
        current_angle = angular_speed*(t1-t0)

    #Forcing our robot to stop
    vel_msg.angular.z = 0
    velocity_publisher.publish(vel_msg)
    #rospy.spin()

def check_pump_picture_waypoint(waypoint, battery):
    pump_nr = None
    if waypoint == "waypoint5":
        pump_nr = 0
    elif waypoint == "waypoint6":
        pump_nr = 1
    print("Taking picture of pump ", pump_nr)
    taking_photo_exe()
    time.sleep(1.0)

    battery -= 5
    print("Battery at ", battery, "%.")
    return battery
    

def check_seals_valve_waypoint(waypoint, battery):
    valve_nr = None
    if waypoint == "waypoint1":
        valve_nr = 0
    elif waypoint == "waypoint2":
        valve_nr = 1
    print("Moving box away to check valve ", valve_nr)
    manipulate_open_manipulator_x()
    
    battery -= 5
    print("Battery at ", battery, "%.")

    return battery

# Charging battery 
def charge_battery_waypoint(waypoint, battery):
    print("Waiting...")
    # Maybe adjust time in pddl it is 20 (might be long)
    time.sleep(5)

    battery += 20
    print("Battery has charged 20%.")
    
    return battery


# Define the global varible: WAYPOINTS  Wpts=[[x_i,y_i]];
# global WAYPOINTS
# WAYPOINTS = [[0.5,0.5],[1.25,1.25]]


# 5) Program here the main commands of your mission planner code
""" Main code ---------------------------------------------------------------------------
"""
if __name__ == '__main__':
    try:
        print()
        print("************ TTK4192 - Assigment 4 **************************")
        print()
        print("AI planners: GraphPlan")
        print("Path-finding: Hybrid A-star")
        print("GNC Controller: PID path-following")
        print("Robot: Turtlebot3 waffle-pi")
        print("date: 20.03.23")
        print()
        print("**************************************************************")
        print()
        print("Press Intro to start ...")
        input_t=input("")
        # 5.0) Testing the GNC module (uncomment lines to test)

        # aea
        # aea 2
        # aea 3
        # aea 4
        

        # Waypoint definition for gazebo simulation

        # Length Lx and Ly of the map
        Lx = 5.21
        Ly = 2.75
        
        # lengths x_i and y_i of the waypoint coordinates
        x0 = 0.15; y0 = 0.15
        x1 = 1.75; y1 = 0.65
        x2 = 1.85; y2 = 0.85
        x3 = 1.95; y3 = 2.7
        x4 = 5.15; y4 = 0.25
        x5 = 0.85; y5 = 0.15
        x6 = 1.35; y6 = 1.05

        # waypoints
        WP0 = [x0, y0]
        WP1 = [x1, y1]
        WP2 = [Lx-x2, y2]
        WP3 = [Lx-x3, y3]
        WP4 = [x4, y4]
        WP5 = [x5, Ly-y5]
        WP6 = [Lx-x6, Ly-y6]

        # additional +-0.17 distance to walls/obstacles to ensure start and end points are safe
        # have to compute this as safety distance 0.17
        WP1_start = [x1, y1-0.17, 0]
        WP2_end = [Lx-x2, y2-0.22, -np.pi/2]

        WP2_start = [Lx-x2, y2-0.22, 0]
        WP3_end = [Lx-x3, y3-0.22, np.pi/2]

        WP3_start = [Lx-x3, y3-0.17, -np.pi/2]
        WP4_end = [x4-0.17, y4+0.17, 0]

        WPtest_start = [0.35, 0.35,np.pi/2]
        WPtest_end = [1.0, 0.5,np.pi/2]
        WPtest_end1 = [1.0, 0.8, 0]


        # Move joint 1 in arm
        # manipulate_open_manipulator_x()


        # # Works exectuing 2 different paths afer one another
        # move_robot_waypoint0_waypoint1(WPtest_start, WPtest_end)
        # check_pump_picture_waypoint(WPtest_end)
        # move_robot_waypoint0_waypoint1(WPtest_end, WPtest_end1)

        # Check if can take a picture in simulation
        # check_pump_picture_waypoint(WP1_start)

        # Check if can rotate as the seals operation
        # check_seals_valve_waypoint(WP1_start)

        test_points = {
            "waypoint0": [0.35, 0.35, 0],
            "waypoint1": [x1, y1-0.28, -np.pi],
            "waypoint2": [Lx-x2, y2+0.28, 0],
            "waypoint3": [Lx-x3, Ly-0.28, -np.pi/2],
            "waypoint4": [Lx-0.28, 0.2+0.28, np.pi/2],
            "waypoint5": [x5, Ly-y5, np.pi/2],
            "waypoint6": [Lx-x6, Ly-y6-0.28, np.pi]
        }

        # # check_pose_safety(test_points)
        # move_robot_waypoint0_waypoint1(test_points["waypoint2"], test_points["waypoint6"])
        # move_robot_waypoint0_waypoint1(test_points["waypoint6"], test_points["waypoint1"])

        # move_robot_waypoint0_waypoint1(test_points["waypoint1"], test_points["waypoint2"])
        # move_robot_waypoint0_waypoint1(test_points["waypoint2"], test_points["waypoint4"])
        # move_robot_waypoint0_waypoint1(test_points["waypoint4"], test_points["waypoint5"])

        #move_robot_waypoint0_waypoint1(test_points["waypoint5"], test_points["waypoint3"])
        WAYPOINT_DICT = test_points   

		# 5.1) Starting the AI Planner
        plan_general=[]
        a_plan=1  # 1 for graph plan, 0 for no plan   
        if a_plan == 1:
            time.sleep(1)
            planner_root = "/home/missionplanning/catkin_ws/src/temporal-planning-main/temporal-planning"
            activate_path = "/home/missionplanning/catkin_ws/src/temporal-planning-main/bin/activate"
            existing_plan_file = "/home/missionplanning/catkin_ws/src/temporal-planning-main/temporal-planning/tmp_sas_plan.2"

            domain = "/home/missionplanning/catkin_ws/src/temporal-planning-main/temporal-planning/domains/ttk4192/domain/PDDL_domain_battery.pddl"
            problem = "/home/missionplanning/catkin_ws/src/temporal-planning-main/temporal-planning/domains/ttk4192/problem/PDDL_problem_battery.pddl"
            planning_time = run_stp_temporal_planner(domain, problem, planner_root, activate_path, existing_plan_file)
            if planning_time is None:
                sys.exit(1)

            plan_file = find_latest_plan_file(planner_root)
            if plan_file is None:
                print("No plan file found.")
                sys.exit(1)

            t_parse = time.time()
            plan_general = read_stp_plan(plan_file)
            parsing_time = time.time() - t_parse

            print("Plan parsing time: {:.3f} s".format(parsing_time))
            #print("Total plan generation + parsing time: {:.3f} s".format(planning_time + parsing_time))

            print("Plan:")
            for p in plan_general:
                print("  ", p)
        else:
           time.sleep(1)
           print("No valid option")
   
        # Home the manipulator before starting to drive
        manipulator = OpenManipulatorX()
        manipulator.homing()

        # 5.2) Reading the plan 
        print("  ")
        print("Reading the plan from AI planner")
        print("  ")
        plan_general=plan_general
        print(plan_general[0])

        # 5.3) Start mission execution 
        # convert string into functions and executing
        print("")
        print("Starting mission execution")
        # Start simulations with battery = 100%
        battery=100
        task_finished=0
        task_total=len(plan_general)
        i_ini=0
        while i_ini < task_total:
            # move_robot_waypoint0_waypoint1()
            #taking_photo_exe()

            plan_temp = plan_general[i_ini].split()
            print("")
            print("Current action:", plan_temp)

            action_name = plan_temp[0]
            if action_name == "move_robot":
                wp_from = plan_temp[2]
                wp_to = plan_temp[3]

                print("move_robot from", wp_from, "to", wp_to)
                move_robot_waypoint0_waypoint1(
                    WAYPOINT_DICT[wp_from],
                    WAYPOINT_DICT[wp_to]
                )

            elif action_name == "pump_picture":
                wp = plan_temp[2]
                print("Inspect pump at", wp)
                battery = check_pump_picture_waypoint(wp, battery)

            elif action_name == "check_seals":
                wp = plan_temp[2]
                print("Check valve at", wp)
                battery = check_seals_valve_waypoint(wp, battery)

            elif action_name == "charge_battery":
                wp = plan_temp[2]
                print("Charge battery at", wp)
                battery = charge_battery_waypoint(wp, battery)

            else:
                print("Action not implemented:", action_name)

            i_ini = i_ini + 1


        print("")
        print("--------------------------------------")
        print("All tasks were performed successfully")
        time.sleep(10)  

    except rospy.ROSInterruptException:
        rospy.loginfo("Action terminated.")