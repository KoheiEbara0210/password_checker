#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Kohei Ebara
# SPDX-License-Identifier: BSD-3-Clause

set -euo pipefail

WS_DIR="$(cd "$(dirname "$0")/../.." && pwd)"

set +u
source /opt/ros/"${ROS_DISTRO:-jazzy}"/setup.bash
set -u

cd "$WS_DIR"
colcon build --packages-select password_checker

set +u
source "$WS_DIR/install/setup.bash"
set -u

ros2 run password_checker strength_checker &
NODE_PID=$!
trap 'kill $NODE_PID 2>/dev/null || true' EXIT

sleep 2

OUTPUT=$(timeout 5 ros2 topic echo --once /password_strength &
ECHO_PID=$!
sleep 1
ros2 topic pub --once /password std_msgs/msg/String '{data: '\''Abc1234!'\''}' >/dev/null
wait "$ECHO_PID" || true)

echo "$OUTPUT"
echo "$OUTPUT" | grep -q "Strong"
echo "TEST PASSED"
