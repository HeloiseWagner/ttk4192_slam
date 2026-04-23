# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "ca2_ttk4192: 0 messages, 3 services")

set(MSG_I_FLAGS "-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg;-Igeometry_msgs:/opt/ros/noetic/share/geometry_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(ca2_ttk4192_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv" NAME_WE)
add_custom_target(_ca2_ttk4192_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "ca2_ttk4192" "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv" "geometry_msgs/Point"
)

get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv" NAME_WE)
add_custom_target(_ca2_ttk4192_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "ca2_ttk4192" "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv" "geometry_msgs/Point"
)

get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv" NAME_WE)
add_custom_target(_ca2_ttk4192_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "ca2_ttk4192" "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv" "geometry_msgs/Point"
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages

### Generating Services
_generate_srv_cpp(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_cpp(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_cpp(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/ca2_ttk4192
)

### Generating Module File
_generate_module_cpp(ca2_ttk4192
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/ca2_ttk4192
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(ca2_ttk4192_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(ca2_ttk4192_generate_messages ca2_ttk4192_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_cpp _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_cpp _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_cpp _ca2_ttk4192_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(ca2_ttk4192_gencpp)
add_dependencies(ca2_ttk4192_gencpp ca2_ttk4192_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS ca2_ttk4192_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages

### Generating Services
_generate_srv_eus(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_eus(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_eus(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/ca2_ttk4192
)

### Generating Module File
_generate_module_eus(ca2_ttk4192
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/ca2_ttk4192
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(ca2_ttk4192_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(ca2_ttk4192_generate_messages ca2_ttk4192_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_eus _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_eus _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_eus _ca2_ttk4192_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(ca2_ttk4192_geneus)
add_dependencies(ca2_ttk4192_geneus ca2_ttk4192_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS ca2_ttk4192_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages

### Generating Services
_generate_srv_lisp(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_lisp(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_lisp(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/ca2_ttk4192
)

### Generating Module File
_generate_module_lisp(ca2_ttk4192
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/ca2_ttk4192
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(ca2_ttk4192_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(ca2_ttk4192_generate_messages ca2_ttk4192_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_lisp _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_lisp _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_lisp _ca2_ttk4192_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(ca2_ttk4192_genlisp)
add_dependencies(ca2_ttk4192_genlisp ca2_ttk4192_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS ca2_ttk4192_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages

### Generating Services
_generate_srv_nodejs(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_nodejs(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_nodejs(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/ca2_ttk4192
)

### Generating Module File
_generate_module_nodejs(ca2_ttk4192
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/ca2_ttk4192
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(ca2_ttk4192_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(ca2_ttk4192_generate_messages ca2_ttk4192_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_nodejs _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_nodejs _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_nodejs _ca2_ttk4192_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(ca2_ttk4192_gennodejs)
add_dependencies(ca2_ttk4192_gennodejs ca2_ttk4192_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS ca2_ttk4192_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages

### Generating Services
_generate_srv_py(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_py(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/ca2_ttk4192
)
_generate_srv_py(ca2_ttk4192
  "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/ca2_ttk4192
)

### Generating Module File
_generate_module_py(ca2_ttk4192
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/ca2_ttk4192
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(ca2_ttk4192_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(ca2_ttk4192_generate_messages ca2_ttk4192_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/positionControl.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_py _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isThroughObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_py _ca2_ttk4192_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/missionplanning/catkin_ws/src/ca2_ttk4192/srv/isInObstacle.srv" NAME_WE)
add_dependencies(ca2_ttk4192_generate_messages_py _ca2_ttk4192_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(ca2_ttk4192_genpy)
add_dependencies(ca2_ttk4192_genpy ca2_ttk4192_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS ca2_ttk4192_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/ca2_ttk4192)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/ca2_ttk4192
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(ca2_ttk4192_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()
if(TARGET geometry_msgs_generate_messages_cpp)
  add_dependencies(ca2_ttk4192_generate_messages_cpp geometry_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/ca2_ttk4192)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/ca2_ttk4192
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(ca2_ttk4192_generate_messages_eus std_msgs_generate_messages_eus)
endif()
if(TARGET geometry_msgs_generate_messages_eus)
  add_dependencies(ca2_ttk4192_generate_messages_eus geometry_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/ca2_ttk4192)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/ca2_ttk4192
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(ca2_ttk4192_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()
if(TARGET geometry_msgs_generate_messages_lisp)
  add_dependencies(ca2_ttk4192_generate_messages_lisp geometry_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/ca2_ttk4192)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/ca2_ttk4192
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(ca2_ttk4192_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()
if(TARGET geometry_msgs_generate_messages_nodejs)
  add_dependencies(ca2_ttk4192_generate_messages_nodejs geometry_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/ca2_ttk4192)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/ca2_ttk4192\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/ca2_ttk4192
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(ca2_ttk4192_generate_messages_py std_msgs_generate_messages_py)
endif()
if(TARGET geometry_msgs_generate_messages_py)
  add_dependencies(ca2_ttk4192_generate_messages_py geometry_msgs_generate_messages_py)
endif()
