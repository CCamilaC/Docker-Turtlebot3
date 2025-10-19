FROM osrf/ros:jazzy-desktop-full

ENV DEBIAN_FRONTEND=noninteractive
ENV TURTLEBOT3_MODEL=burger

# Atualiza e instala pacotes necessários, incluindo TurtleBot3 e Gazebo
RUN apt-get update && apt-get install -y \
    git wget curl vim \
    ros-jazzy-turtlebot3-gazebo \
    ros-jazzy-turtlebot3-bringup \
    ros-jazzy-turtlebot3-teleop \
    ros-jazzy-rosbag2 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root
RUN mkdir -p /root/test_docker

CMD ["bash"]

