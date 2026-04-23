(define (domain robplan)
(:requirements :typing :durative-actions :strips :fluents)
  (:types  
     turtlebot robot camera robo_arm battery - vehicle
     vehicle photo valve pump charger - subject
     waypoint - location
     route
     batt
     costlevel
     )

  (:predicates
    (at ?physical_obj1 - subject ?location1 - location)
    (connects ?route1 - route ?location1 - location ?location2 - location)
    (no_photo ?subject1 - subject)
    (photo ?subject1 - subject)
    (no_seals_check ?subject1 - subject)
    (seals_check ?subject1 - subject)
    (battery-state ?r - robot ?b - batt)
    (route-battery-cost ?rt - route ?c - costlevel)
    (battery-drop ?b1 - batt ?c - costlevel ?b2 - batt)
    (charge-next ?b1 - batt ?b2 - batt)
    (seals-battery-cost ?v - valve ?c - costlevel)
    (photo-battery-cost ?p - pump ?c - costlevel)
   )

(:functions 
    (distance ?O - location ?L - location)
    (route-length ?O - route)
    (speed ?V - vehicle)
)

  (:durative-action move_robot
       :parameters ( ?V - robot ?O - location ?L - location ?R - route ?B1 - batt ?B2 - batt ?C - costlevel)
       :duration (= ?duration (/ (route-length ?R) (speed ?V)))
       :condition (and 
			      (at start (at ?V ?O))
            (at start (connects ?R ?O ?L))
            (at start (battery-state ?V ?B1))
            (at start (route-battery-cost ?R ?C))
            (at start (battery-drop ?B1 ?C ?B2))
       )
       :effect (and 
            (at start (not (at ?V ?O)))
            (at end (at ?V ?L))
            (at end (not (battery-state ?V ?B1)))
            (at end (battery-state ?V ?B2))
        )
    )


 (:durative-action check_seals
       :parameters ( ?V - robot ?L - location ?B - valve ?BAT1 - batt ?BAT2 - batt ?C - costlevel)
       :duration (= ?duration 10)
       :condition (and 
            (over all (at ?V ?L))
            (at start (at ?B ?L))
            (at start (no_seals_check ?B))
            (at start (battery-state ?V ?BAT1))
            (at start (seals-battery-cost ?B ?C))
            (at start (battery-drop ?BAT1 ?C ?BAT2))
       )
       :effect (and 
	        (at start (not (no_seals_check ?B)))
          (at start (not (battery-state ?V ?BAT1)))
          (at start (battery-state ?V ?BAT2))
          (at end (seals_check ?B))
        )
    )

 (:durative-action pump_picture
       :parameters ( ?V - robot ?L - location ?G - camera ?P - pump ?BAT1 - batt ?BAT2 - batt ?C - costlevel)
       :duration (= ?duration 10)
       :condition (and 
            (over all (at ?V ?L))
            (at start (at ?P ?L))
            (at start (no_photo ?P))
            (at start (battery-state ?V ?BAT1))
            (at start (photo-battery-cost ?P ?C))
            (at start (battery-drop ?BAT1 ?C ?BAT2))
       )
       :effect (and 
	        (at start (not (no_photo ?P)))
            (at start (not (battery-state ?V ?BAT1)))
            (at start (battery-state ?V ?BAT2))
            (at end (photo ?P))
        )
    )

 (:durative-action charging_robot
  :parameters (?V - robot ?L - location ?C - charger ?BAT1 - batt ?BAT2 - batt)
  :duration (= ?duration 20)
  :condition (and
    (over all (at ?V ?L))
    (at start (at ?C ?L))
    (at start (battery-state ?V ?BAT1))
    (at start (charge-next ?BAT1 ?BAT2))
  )
  :effect (and
    (at end (not (battery-state ?V ?BAT1)))
    (at end (battery-state ?V ?BAT2))
  )
)

)