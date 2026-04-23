(define (domain robplan)
(:requirements :typing :durative-actions :strips :fluents)
  (:types  
     turtlebot robot camera robo_arm battery - vehicle
     vehicle photo valve pump charger - subject
     waypoint battery_station - location
     route
     )

  (:predicates
    (at ?physical_obj1 - subject ?location1 - location)
    (available ?subject1 - subject)
    (connects ?route1 - route ?location1 - location ?location2 - location)
    (route_available ?route1 - route)
    (no_photo ?subject1 - subject)
    (photo ?subject1 - subject)
    (no_seals_check ?subject1 - subject)
    (seals_check ?subject1 - subject)
    (not_charged ?subject1 - subject)
    (charged ?subject1 - subject)
   )

(:functions 
    (distance ?O - location ?L - location)
    (route-length ?O - route)
    (speed ?V - vehicle)
)

  (:durative-action move_robot
       :parameters ( ?V - robot ?O - location ?L - location ?R - route)
       :duration (= ?duration (/ (route-length ?R) (speed ?V)))
       :condition (and 
			(at start (at ?V ?O))
            (at start (connects ?R ?O ?L))
       )
       :effect (and 
            (at start (not (at ?V ?O)))
            (at end (at ?V ?L))
        )
    )


 (:durative-action check_seals
       :parameters ( ?V - robot ?L - location ?B - valve)
       :duration (= ?duration 10)
       :condition (and 
            (over all (at ?V ?L))
            (at start (at ?B ?L))
            (at start (no_seals_check ?B))
       )
       :effect (and 
	        (at start (not (no_seals_check ?B)))
            (at end (seals_check ?B))
        )
    )

 (:durative-action pump_picture
       :parameters ( ?V - robot ?L - location ?G - camera ?P - pump)
       :duration (= ?duration 10)
       :condition (and 
            (over all (at ?V ?L))
            (at start (at ?P ?L))
            (at start (available ?G))
            (at start (no_photo ?P))
       )
       :effect (and 
	        (at start (not (no_photo ?P)))
            (at end (photo ?P))
        )
    )

 (:durative-action charging_robot
    :parameters (?V - robot ?L - location ?C - charger ?B - battery)
    :duration (= ?duration 20)
    :condition (and
                 (over all (at ?V ?L))
                 (at start (at ?C ?L))
                 (at start (available ?V))
                 (at start (available ?C))
                 (at start (not_charged ?B))
               )
    :effect (and
              (at start (not (available ?C)))
              (at start (not (not_charged ?B)))
              (at end (charged ?B))
              (at end (available ?C))
            )
  )

)