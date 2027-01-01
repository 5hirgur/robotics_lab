FROM ros:jazzy-ros-base-noble

RUN apt-get update && apt-get install -y \
    git \
    git-lfs \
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
    ca-certificates \
    curl \
    libegl1 \
    libgl1 \
    libx11-xcb1 \
    libxcursor1 \
    libxi6 \
    libxkbcommon-x11-0 \
    libxrandr2 \
    libxrender1 \
    && rm -rf /var/lib/apt/lists/*

# urdf-viz (upstream only publishes an x86_64 binary for Linux)
ARG URDF_VIZ_VERSION=0.46.1
ARG URDF_VIZ_SHA256=64db78dfdad2b36ded29b92050c550b0864075ada64953b6d17decab742250d7
RUN curl -fsSL -o /tmp/urdf-viz.tar.gz \
        "https://github.com/openrr/urdf-viz/releases/download/v${URDF_VIZ_VERSION}/urdf-viz-x86_64-unknown-linux-gnu.tar.gz" \
    && echo "${URDF_VIZ_SHA256}  /tmp/urdf-viz.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/urdf-viz.tar.gz --no-same-owner -C /usr/local/bin urdf-viz \
    && rm /tmp/urdf-viz.tar.gz \
    && urdf-viz --version

# Claude Code
ARG CLAUDE_CODE_VERSION=2.1.358
ENV PATH="/root/.local/bin:${PATH}"
RUN curl -fsSL -o /tmp/claude-install.sh https://claude.ai/install.sh \
    && bash /tmp/claude-install.sh "${CLAUDE_CODE_VERSION}" \
    && rm /tmp/claude-install.sh \
    && claude --version

# Global Claude rules, loaded in every project.
# Path is relative to the build context, which is docker/:
#   docker build -t <image> docker/
COPY CLAUDE.md /root/.claude/CLAUDE.md

WORKDIR /workspace

CMD ["bash"]
