ros2 run password_checker strength_checker >/dev/null 2>&1 &
NODE_PID=$!
trap 'kill $NODE_PID 2>/dev/null || true' EXIT

sleep 3

timeout 10 ros2 topic echo --once /password_strength std_msgs/msg/String > "$OUT_FILE" 2>&1 &
ECHO_PID=$!
sleep 2

timeout 5 ros2 topic pub --once /password std_msgs/msg/String '{data: '\''Abc1234!'\''}' >/dev/null 2>&1 || true
wait "$ECHO_PID" || true

cat "$OUT_FILE"
grep -q "Strong" "$OUT_FILE"
echo "TEST PASSED"
