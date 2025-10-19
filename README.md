# 1) How to Set Up the System

**Step-by-step guide to install Docker and NVIDIA Toolkit:**

### 1.1 Install Docker on Ubuntu
```bash
sudo apt update
sudo apt install docker.io -y
```
You can also check the official guide here: [Docker Install on Ubuntu](https://docs.docker.com/engine/install/ubuntu/#os-requirements)


### 1.2 NVIDIA Container Toolkit (Optional, for GPU support)

Follow the official NVIDIA instructions: [NVIDIA Container Toolkit Installation](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)

**Notes / Troubleshooting:**
You might encounter some issues during this process (just like I did 😉). Feel free to ask questions, and we can try to solve them together.

# 2) How to Create a Docker Container

Before running the container or opening it in another terminal, it is important to allow GUI applications from the container to display on your host screen:
```
xhost +local:root
```
This allows programs running as root inside the container to open windows on your desktop.

Run this once per session on the host.

### 2.1 Run the Docker Container

Navigate to the directory where your Dockerfile is located, then run:

```
sudo docker run -it \
    --gpus all \                # optional, only if you want GPU support
    -e DISPLAY=$DISPLAY \
    -e QT_X11_NO_MITSHM=1 \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    -v ~/test_docker:/root/test_docker \
    --name ros2_turtlebot3 \
    ros2_jazzy_turtlebot3
```

#### Important:

Replace ~/test_docker with the local folder where you want the container files to be saved.

The first time you run this command, it creates and starts the container. Later, you can use simpler commands to start, stop, or attach to the container.

### 2.2 Start / Stop / Open Another Terminal in the Container

To start the container again:
```
sudo docker start -ai ros2_turtlebot3
```
To stop the container:
```
sudo docker stop ros2_turtlebot3
```
To open another terminal inside the same container:
```
sudo docker exec -it ros2_turtlebot3 bash
```
### Note:
If the container name (ros2_turtlebot3) does not work, you can use the container ID instead.
To find the container ID, run:
```
sudo docker ps -a
```
This will list all containers with their names and IDs. You can then replace the name with the ID in the commands above.


# 3) Configure ROS2 Environment

Once the container is running, source the ROS2 setup file:
```
source /opt/ros/jazzy/setup.bash
```
# 4) Test Your Environment
### 4.1 Launch TurtleBot3 in Gazebo
```
ros2 launch turtlebot3_gazebo turtlebot3_world.launch.py
```
This opens Gazebo with the TurtleBot3 ready to move.

### 4.2 Move the Robot

In another terminal inside the container, run the teleop command to control the robot with your keyboard:
```
ros2 run turtlebot3_teleop teleop_keyboard

```
Use the keys w, a, s, d to move the robot forward, left, backward, and right.

Press space or s to stop.

Press Ctrl + C to exit teleop mode.

### 4.3 Record Rosbags

In another terminal (inside the container):
```
ros2 bag record -a -o /root/test_docker/rosbag_test
```
-a → record all topics

-o → output folder (mapped to your host machine)

Press Ctrl + C to stop recording.

The rosbags will be saved in ~/test_docker/rosbag_test on your host.

# Notes

Always run xhost +local:root before opening containers with GUI applications.

GPU usage is optional; the container works on CPU as well.

Everything saved inside /root/test_docker persists on your host, so you don’t lose files when the container is closed.

This setup allows you to simulate, control, and record data from the TurtleBot3 using ROS2 Jazzy entirely inside Docker.




