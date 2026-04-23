(define (problem robplan) (:domain robplan)
(:objects

turtlebot0 - robot
camera0 - camera
charger0 charger1 charger2 - charger
robo_arm0 - robo_arm
battery0 - battery
valve0 valve1 - valve
pump0 pump1 - pump
waypoint0 waypoint1 waypoint2 waypoint3 waypoint4 waypoint5 waypoint6 - waypoint
d01 d02 d03 d04 d05 d06  - route
d10 d12 d13 d14 d15 d16  - route
d20 d21 d23 d24 d25 d26  - route
d30 d31 d32 d34 d35 d36  - route
d40 d41 d42 d43 d45 d46  - route
d50 d51 d52 d53 d54 d56  - route
d60 d61 d62 d63 d64 d65  - route

b00 b05 b10 b15 b20 b25 b30 b35 b40 b45
b50 b55 b60 b65 b70 b75 b80 b85 b90 b95 - batt

cost01 cost02 cost04 cost06 cost08 - costlevel
)

(:init
(= (speed turtlebot0) 0.18)

(connects d01 waypoint0 waypoint1)
(connects d02 waypoint0 waypoint2)
(connects d03 waypoint0 waypoint3)
(connects d04 waypoint0 waypoint4)
(connects d05 waypoint0 waypoint5)
(connects d06 waypoint0 waypoint6)

(connects d10 waypoint1 waypoint0)
(connects d12 waypoint1 waypoint2)
(connects d13 waypoint1 waypoint3)
(connects d14 waypoint1 waypoint4)
(connects d15 waypoint1 waypoint5)
(connects d16 waypoint1 waypoint6)

(connects d20 waypoint2 waypoint0)
(connects d21 waypoint2 waypoint1)
(connects d23 waypoint2 waypoint3)
(connects d24 waypoint2 waypoint4)
(connects d25 waypoint2 waypoint5)
(connects d26 waypoint2 waypoint6)

(connects d30 waypoint3 waypoint0)
(connects d31 waypoint3 waypoint1)
(connects d32 waypoint3 waypoint2)
(connects d34 waypoint3 waypoint4)
(connects d35 waypoint3 waypoint5)
(connects d36 waypoint3 waypoint6)

(connects d40 waypoint4 waypoint0)
(connects d41 waypoint4 waypoint1)
(connects d42 waypoint4 waypoint2)
(connects d43 waypoint4 waypoint3)
(connects d45 waypoint4 waypoint5)
(connects d46 waypoint4 waypoint6)

(connects d50 waypoint5 waypoint0)
(connects d51 waypoint5 waypoint1)
(connects d52 waypoint5 waypoint2)
(connects d53 waypoint5 waypoint3)
(connects d54 waypoint5 waypoint4)
(connects d56 waypoint5 waypoint6)

(connects d60 waypoint6 waypoint0)
(connects d61 waypoint6 waypoint1)
(connects d62 waypoint6 waypoint2)
(connects d63 waypoint6 waypoint3)
(connects d64 waypoint6 waypoint4)
(connects d65 waypoint6 waypoint5)

;; updated route lengths 

(= (route-length d01) 1.68 )
(= (route-length d02) 3.29 )
(= (route-length d03) 4.02 )
(= (route-length d04) 5.0 )
(= (route-length d05) 2.55 )
(= (route-length d06) 4.02 )

(= (route-length d10) 1.68 )
(= (route-length d12) 1.62 )
(= (route-length d13) 2.55 )
(= (route-length d14) 3.42 )
(= (route-length d15) 2.15 )
(= (route-length d16) 2.36 )

(= (route-length d20) 3.29 )
(= (route-length d21) 1.62 )
(= (route-length d23) 1.85 )
(= (route-length d24) 1.89 )
(= (route-length d25) 3.06 )
(= (route-length d26) 0.99 )

(= (route-length d30) 4.02 )
(= (route-length d31) 2.55 )
(= (route-length d32) 1.85 )
(= (route-length d34) 3.09 )
(= (route-length d35) 2.41 )
(= (route-length d36) 1.17 )

(= (route-length d40) 5.0 )
(= (route-length d41) 3.42 )
(= (route-length d42) 1.89 )
(= (route-length d43) 3.09 )
(= (route-length d45) 4.9 )
(= (route-length d46) 1.94 )

(= (route-length d50) 2.55 )
(= (route-length d51) 2.15 )
(= (route-length d52) 3.06 )
(= (route-length d53) 2.41 )
(= (route-length d54) 4.9 )
(= (route-length d56) 3.14 )

(= (route-length d60) 4.02 )
(= (route-length d61) 2.36 )
(= (route-length d62) 0.99 )
(= (route-length d63) 1.17 )
(= (route-length d64) 1.94 )
(= (route-length d65) 3.14 )

(at turtlebot0 waypoint0)

(at valve0 waypoint1)
(at valve1 waypoint2)
(no_seals_check valve0)
(no_seals_check valve1)

(at pump0 waypoint5)
(at pump1 waypoint6)
(no_photo pump0)
(no_photo pump1)



(at charger0 waypoint0)
(at charger1 waypoint4)
(at charger2 waypoint3)

;; initial battery state
(battery-state turtlebot0 b60)

;; battery cost for non-move actions
(seals-battery-cost valve0 cost01)
(seals-battery-cost valve1 cost01)
(photo-battery-cost pump0 cost01)
(photo-battery-cost pump1 cost01)


(route-battery-cost d01 cost02)
(route-battery-cost d02 cost06)
(route-battery-cost d03 cost08)
(route-battery-cost d04 cost08)
(route-battery-cost d05 cost04)
(route-battery-cost d06 cost08)

(route-battery-cost d10 cost02)
(route-battery-cost d12 cost02)
(route-battery-cost d13 cost04)
(route-battery-cost d14 cost06)
(route-battery-cost d15 cost04)
(route-battery-cost d16 cost04)

(route-battery-cost d20 cost06)
(route-battery-cost d21 cost02)
(route-battery-cost d23 cost02)
(route-battery-cost d24 cost02)
(route-battery-cost d25 cost06)
(route-battery-cost d26 cost01)

(route-battery-cost d30 cost08)
(route-battery-cost d31 cost04)
(route-battery-cost d32 cost02)
(route-battery-cost d34 cost06)
(route-battery-cost d35 cost04)
(route-battery-cost d36 cost01)

(route-battery-cost d40 cost08)
(route-battery-cost d41 cost06)
(route-battery-cost d42 cost02)
(route-battery-cost d43 cost06)
(route-battery-cost d45 cost08)
(route-battery-cost d46 cost02)

(route-battery-cost d50 cost04)
(route-battery-cost d51 cost04)
(route-battery-cost d52 cost06)
(route-battery-cost d53 cost04)
(route-battery-cost d54 cost08)
(route-battery-cost d56 cost06)

(route-battery-cost d60 cost08)
(route-battery-cost d61 cost04)
(route-battery-cost d62 cost01)
(route-battery-cost d63 cost01)
(route-battery-cost d64 cost02)
(route-battery-cost d65 cost06)

;; charging transitions (+5%)
(charge-next b00 b05)
(charge-next b05 b10)
(charge-next b10 b15)
(charge-next b15 b20)
(charge-next b20 b25)
(charge-next b25 b30)
(charge-next b30 b35)
(charge-next b35 b40)
(charge-next b40 b45)
(charge-next b45 b50)
(charge-next b50 b55)
(charge-next b55 b60)
(charge-next b60 b65)
(charge-next b65 b70)
(charge-next b70 b75)
(charge-next b75 b80)
(charge-next b80 b85)
(charge-next b85 b90)
(charge-next b90 b95)

;; battery drops for cost01 (= 5%)
(battery-drop b05 cost01 b00)
(battery-drop b10 cost01 b05)
(battery-drop b15 cost01 b10)
(battery-drop b20 cost01 b15)
(battery-drop b25 cost01 b20)
(battery-drop b30 cost01 b25)
(battery-drop b35 cost01 b30)
(battery-drop b40 cost01 b35)
(battery-drop b45 cost01 b40)
(battery-drop b50 cost01 b45)
(battery-drop b55 cost01 b50)
(battery-drop b60 cost01 b55)
(battery-drop b65 cost01 b60)
(battery-drop b70 cost01 b65)
(battery-drop b75 cost01 b70)
(battery-drop b80 cost01 b75)
(battery-drop b85 cost01 b80)
(battery-drop b90 cost01 b85)
(battery-drop b95 cost01 b90)

;; battery drops for cost02 (= 10%)
(battery-drop b10 cost02 b00)
(battery-drop b15 cost02 b05)
(battery-drop b20 cost02 b10)
(battery-drop b25 cost02 b15)
(battery-drop b30 cost02 b20)
(battery-drop b35 cost02 b25)
(battery-drop b40 cost02 b30)
(battery-drop b45 cost02 b35)
(battery-drop b50 cost02 b40)
(battery-drop b55 cost02 b45)
(battery-drop b60 cost02 b50)
(battery-drop b65 cost02 b55)
(battery-drop b70 cost02 b60)
(battery-drop b75 cost02 b65)
(battery-drop b80 cost02 b70)
(battery-drop b85 cost02 b75)
(battery-drop b90 cost02 b80)
(battery-drop b95 cost02 b85)

;; battery drops for cost04 (= 20%)
(battery-drop b20 cost04 b00)
(battery-drop b25 cost04 b05)
(battery-drop b30 cost04 b10)
(battery-drop b35 cost04 b15)
(battery-drop b40 cost04 b20)
(battery-drop b45 cost04 b25)
(battery-drop b50 cost04 b30)
(battery-drop b55 cost04 b35)
(battery-drop b60 cost04 b40)
(battery-drop b65 cost04 b45)
(battery-drop b70 cost04 b50)
(battery-drop b75 cost04 b55)
(battery-drop b80 cost04 b60)
(battery-drop b85 cost04 b65)
(battery-drop b90 cost04 b70)
(battery-drop b95 cost04 b75)

;; battery drops for cost06 (= 30%)
(battery-drop b30 cost06 b00)
(battery-drop b35 cost06 b05)
(battery-drop b40 cost06 b10)
(battery-drop b45 cost06 b15)
(battery-drop b50 cost06 b20)
(battery-drop b55 cost06 b25)
(battery-drop b60 cost06 b30)
(battery-drop b65 cost06 b35)
(battery-drop b70 cost06 b40)
(battery-drop b75 cost06 b45)
(battery-drop b80 cost06 b50)
(battery-drop b85 cost06 b55)
(battery-drop b90 cost06 b60)
(battery-drop b95 cost06 b65)

;; battery drops for cost08 (= 40%)
(battery-drop b40 cost08 b00)
(battery-drop b45 cost08 b05)
(battery-drop b50 cost08 b10)
(battery-drop b55 cost08 b15)
(battery-drop b60 cost08 b20)
(battery-drop b65 cost08 b25)
(battery-drop b70 cost08 b30)
(battery-drop b75 cost08 b35)
(battery-drop b80 cost08 b40)
(battery-drop b85 cost08 b45)
(battery-drop b90 cost08 b50)
(battery-drop b95 cost08 b55)
)
(:goal (and
    (at turtlebot0 waypoint3)
    (seals_check valve0)
    (seals_check valve1)
    (photo pump0)
    (photo pump1)
    ; (charged battery0)
    ; (battery-state turtlebot0 b60)
)
)
(:metric minimize (total-time))
)