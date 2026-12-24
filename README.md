# password_checker

[![ROS 2 CI](https://github.com/KoheiEbara0210/password_checker/actions/workflows/test.yml/badge.svg)](https://github.com/KoheiEbara0210/password_checker/actions/workflows/test.yml)

入力されたパスワードの強度を判定し、改善アドバイスを返す ROS 2 パッケージです。

## 機能・トピック構成

`strength_checker` ノードは、受信した文字列の長さ・大文字・小文字・数字・記号の有無から強度を3段階（`Strong` / `Medium` / `Weak`）で評価します。

| 方向 | トピック名 | 型 | 内容 |
| :--- | :--- | :--- | :--- |
| Subscribe | `/password` | `std_msgs/msg/String` | 判定対象のパスワード |
| Publish | `/password_strength` | `std_msgs/msg/String` | 判定結果（`Strong`, `Medium`, `Weak`） |
| Publish | `/password_advice` | `std_msgs/msg/String` | 改善アドバイス |

## 動作確認環境

- OS: Ubuntu 24.04 LTS
- ROS 2: Jazzy Jalisco
- Python: 3.12

## ビルド方法

```bash
cd ~/ros2_ws/src
git clone git@github.com:KoheiEbara0210/password_checker.git
cd ~/ros2_ws
colcon build --packages-select password_checker
source install/setup.bash
