FROM ros:jazzy-ros-base-noble

RUN apt-get update && apt-get install -y \
    git \
    nano \
    build-essential \
    cmake \
    python3-pip \
    python3-venv \
    python3-colcon-common-extensions \
    python3-rosdep \
    python3-vcstool \
    ros-jazzy-xacro \
    ros-jazzy-robot-state-publisher \
    ros-jazzy-ros2-control \
    ros-jazzy-ros2-controllers \
    ros-jazzy-rviz2 \
    ros-jazzy-spacenav \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["bash"]
