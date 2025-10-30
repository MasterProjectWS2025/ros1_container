FROM ros:noetic-ros-base@sha256:72b8bc59035dc0a5b8e07aae28c16caa84192971d72d207c72ed734fb1d5e97d

# List of packages to install
RUN apt-get update && apt-get install -y \
  vim \
  git \
  ros-noetic-image-proc \
  ros-noetic-tf2-tools \
  ros-noetic-rviz \
  ros-noetic-rqt \
  ros-noetic-rqt-common-plugins \
  ros-noetic-pcl-ros \
  python3-pip \
  sudo \
  bluez \
  bluetooth \
  ros-dev-tools \
  build-essential \
  curl \
  clang 
  # python3.10-venv

RUN apt-get install -y software-properties-common
RUN add-apt-repository ppa:maveonair/helix-editor
RUN apt-get install -y helix

# ROS Rust Dependencies
RUN apt-get install -y git libclang-dev python3-pip python3-vcstool

# Create workspace
RUN mkdir /ros_ws

# Switch to the new user
WORKDIR /ros_ws

# Install RUST
RUN curl https://sh.rustup.rs -sSf | bash -s -- -y
RUN echo 'source $HOME/.cargo/env' >> /root/.bashrc

RUN echo 'source /opt/ros/noetic/setup.bash' >> /root/.bashrc

RUN apt install ros-noetic-turtlesim


ENTRYPOINT ["/bin/bash", "-c", "source /opt/ros/noetic/setup.bash && roscore"]
  
