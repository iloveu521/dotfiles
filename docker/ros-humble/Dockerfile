FROM osrf/ros:humble-desktop

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && \
    apt install -y --no-install-recommends \
      build-essential \
      cmake \
      git \
      gdb \
      clangd \
      python3-colcon-common-extensions \
      python3-rosdep \
      python3-vcstool \
      ros-humble-gazebo-ros-pkgs \
      ros-humble-xacro \
      ros-humble-robot-state-publisher \
      ros-humble-joint-state-publisher \
      mesa-utils \
      xauth \
      && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace


RUN echo "source /opt/ros/humble/setup.bash" \
    >> /etc/bash.bashrc

CMD ["bash"]





