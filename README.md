# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

## MQTT 通知功能

需要部署 MQTT 服务器
```sh
mkdir -p ~/mosquitto/config
# 创建配置文件
cat <<EOF > ~/mosquitto/config/mosquitto.conf
listener 1883
allow_anonymous true
persistence true
persistence_location /mosquitto/data/
log_dest file /mosquitto/log/mosquitto.log
EOF

# 启动容器，映射 1883 端口
docker run -d --name mqtt \
  -p 1883:1883 \
  -v ~/mosquitto/config:/mosquitto/config \
  -v ~/mosquitto/data:/mosquitto/data \
  -v ~/mosquitto/log:/mosquitto/log \
  eclipse-mosquitto
```

部署后可以这么测试, 在 ~/.bashrc 里 source ~/.config/nvim/mqtt_profile
