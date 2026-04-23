#!/usr/bin/env python3
import rospy
import os
import tf
import numpy as np
import matplotlib.pyplot as plt
from geometry_msgs.msg import Twist, PoseStamped, PoseWithCovarianceStamped
import actionlib
from move_base_msgs.msg import MoveBaseActionResult
from control_msgs.msg import FollowJointTrajectoryActionGoal, FollowJointTrajectoryGoal
from trajectory_msgs.msg import JointTrajectoryPoint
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
from scipy.spatial.transform import Rotation as R
import cv2
from std_msgs.msg import String
from sensor_msgs.msg import Image
from cv_bridge import CvBridge, CvBridgeError
import shutil
import copy
import moveit_commander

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


#2) SLAM module (path-planning and execution)
"""  Robot SLAM module ----------------------------------------------------------------------
"""
class RobotSLAM:
    def __init__(self):
        goal_topic = "/move_base_simple/goal"
        self.goal_pub = rospy.Publisher(goal_topic, PoseStamped, queue_size=10)

        pose_topic = "/initialpose"
        self.init_pub = rospy.Publisher(pose_topic, PoseWithCovarianceStamped, queue_size=10)

        result_topic = "/move_base/result"
        self.result_sub = rospy.Subscriber(result_topic, MoveBaseActionResult, self.result_callback, queue_size=10)
        self.result = None
        rospy.loginfo("finished_init")

    def result_callback(self, data):
        data = data 
        self.result = data.status.status
    
    def move_robot(self, pose):
        geometry_msg = PoseStamped()

        geometry_msg.header.frame_id = "map"
        geometry_msg.pose.position.x = pose[0]
        geometry_msg.pose.position.y = pose[1]
        geometry_msg.pose.position.z = 0

        # calculate rotational quaternion
        angle = pose[2] 
        rotation = R.from_euler('z', angle)
        quaternion = rotation.as_quat() 
        geometry_msg.pose.orientation.x = quaternion[0]
        geometry_msg.pose.orientation.y = quaternion[1]
        geometry_msg.pose.orientation.z = quaternion[2]
        geometry_msg.pose.orientation.w = quaternion[3]

        rospy.loginfo("Geometry message published to move to goal")
        self.goal_pub.publish(geometry_msg)

        return 

    def init_robot(self, pose):
        geometry_msg = PoseWithCovarianceStamped()

        geometry_msg.header.frame_id = "map"
        geometry_msg.pose.pose.position.x = pose[0]
        geometry_msg.pose.pose.position.y = pose[1]
        geometry_msg.pose.pose.position.z = 0

        # calculate rotational quaternion
        angle = pose[2] 
        rotation = R.from_euler('z', angle)
        quaternion = rotation.as_quat() 
        geometry_msg.pose.pose.orientation.x = quaternion[0]
        geometry_msg.pose.pose.orientation.y = quaternion[1]
        geometry_msg.pose.pose.orientation.z = quaternion[2]
        geometry_msg.pose.pose.orientation.w = quaternion[3]

        rospy.loginfo(" message published init slam")

        self.init_pub.publish(geometry_msg)

        return 
    

    def robot_slam(self, pose, init):
        if init:
            self.init_robot(pose)
        else:
            self.move_robot(pose)
            self.result = None
            while self.result != 3:
                rospy.sleep(0.1)
            
        return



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
        time.sleep(1)
        self.gripper[0] = -0.01
        self.gripper_group.set_joint_value_target(self.gripper)
        self.gripper_group.go()
        time.sleep(1)
        self.arm_pose.pose.position.x -= 0.05
        self.arm_pose.pose.position.z += 0.1
        time.sleep(1)
        self.arm_group.set_pose_target(self.arm_pose)
        self.arm_group.go()

    def place(self):
        print("Place box to the left.")
        self.arm_pose.pose.position.x += 0.05
        self.arm_pose.pose.position.y += 0.07
        self.arm_pose.pose.position.z -= 0.1
        position = [self.arm_pose.pose.position.x, 
                    self.arm_pose.pose.position.y, 
                    self.arm_pose.pose.position.z]
        self.arm_group.set_position_target(position)
        self.arm_group.go()
        time.sleep(1)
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
    time.sleep(1)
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
        y7 = 0.2


        # safety distance
        sd = 0.3

        waypoints = {
            "waypoint0": [x0+sd, y0+sd, 0],
            "waypoint1": [x1, y1-sd, -np.pi],
            "waypoint2": [Lx-x2, y2+sd, 0],
            "waypoint3": [Lx-x3, Ly-sd, -np.pi/2],
            "waypoint4": [Lx-sd, y7+sd, np.pi/2],
            "waypoint5": [x5-0.1, Ly-y5+0.1, np.pi/2],
            "waypoint6": [Lx-x6, Ly-y6-sd, np.pi/2]
        }

        WAYPOINT_DICT = waypoints   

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
        # initialize robot slam
        slam = RobotSLAM()
        while i_ini < task_total:

            plan_temp = plan_general[i_ini].split()
            print("")
            print("Current action:", plan_temp)

            action_name = plan_temp[0]
            if action_name == "move_robot":
                wp_from = plan_temp[2]
                print(wp_from)
                wp_to = plan_temp[3]

                init = False
                print("move_robot from", wp_from, "to", wp_to)
                if wp_from=="waypoint2":
                    print("init slam since true")
                    init=True
                    slam.robot_slam(WAYPOINT_DICT[wp_from], init)
                    init=False
                print("move robot ro second waypoint")
                slam.robot_slam(WAYPOINT_DICT[wp_to], init)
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