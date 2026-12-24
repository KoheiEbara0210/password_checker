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

OUT_FILE="/tmp/password_strength_out.txt"
rm -f "$OUT_FILE"

ros2 run password_checker strength_checker >/dev/null 2>&1 &
NODE_PID=$!
trap 'kill $NODE_PID 2>/dev/null || true' EXIT

sleep 2

timeout 10 ros2 topic echo --once /password_strength > "$OUT_FILE" 2>&1 &
ECHO_PID=$!
sleep 2

timeout 5 ros2 topic pub --once /password std_msgs/msg/String '{data: '\''Abc1234!'\''}' >/dev/null 2>&1 || true
wait "$ECHO_PID" || true

cat "$OUT_FILE"
grep -q "Strong" "$OUT_FILE"
echo "TEST PASSED"
