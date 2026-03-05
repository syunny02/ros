#!/bin/bash
# xArm7 MRAC+DRL 启动步骤
# 使用方法：直接复制各终端的命令执行

echo "=== 终端1：启动 Gazebo ==="
echo "source ~/activate_ros2.sh"
echo "ros2 launch xarm_gazebo xarm7_beside_table_gazebo.launch.py"
echo ""
echo "=== 终端2：加载控制器（等 Gazebo 完全加载后执行）==="
echo "source ~/activate_ros2.sh"
echo "ros2 control set_controller_state joint_state_broadcaster active"
echo "ros2 control set_controller_state xarm7_traj_controller inactive"
echo "ros2 control set_controller_state xarm7_traj_controller active"
echo ""
echo "=== 终端3：启动控制节点 ==="
echo "source ~/activate_ros2.sh"
echo "cd ~/dev_ws/scripts"
echo "python3 xarm7_mrac_drl_vis.py --ros-args -p use_sim_time:=true"
echo ""
echo "=== Visdom 可视化 ==="
echo "浏览器打开：http://localhost:8097"
