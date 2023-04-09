## 前提准备

> 部署管理端面板 elasticjob-lite-ui 
  ```
  ## 拉取镜像
  docker pull apache/shardingsphere-elasticjob-lite-ui:latest
  
  ## 运行容器
  docker run --name elasticjob-lite-ui --restart always -p 8088:8088 -d apache/shardingsphere-elasticjob-lite-ui:latest
  
  ## 页面访问方式
  ## 地址：http://159.75.138.212:8088/index.html#/login
  ## 账号：root
  ## 密码：root
  ``` 

> 部署注册中心 zookeeper 
  ```
  ## 拉取镜像
  docker pull zookeeper:latest
  
  ## 运行容器
  docker run --name zookeeper --restart always -p 2181:2181 -d zookeeper:latest
  ```

> 使用docker-maven插件构建，.m2/setting.xml文件添加spotify插件组
  ```
  <pluginGroups><pluginGroup>com.spotify</pluginGroup></pluginGroups>
  ```

## docker镜像分别构建、推送

> 构建命令
  ```
  mvn clean package dockerfile:build
  ```

> 推送命令
  ```
  <!-- docker hub -->
  docker login -u garden12138 -p garden520
  docker push garden12138/elasticjob-lite-backend:1.0.0
  <!-- harbor -->
  docker login 159.75.138.212:80 -u admin -p garden520
  docker push 159.75.138.212:80/garden12138/elasticjob-lite-backend:1.0.0
  ```

## docker镜像一键构建、推送

> .m2/setting.xml文件添加远程镜像仓库
  ```
  <!-- docker hub -->
  <server>
      <id>docker.io</id>
      <username>garden12138</username>
      <password>garden520</password>
  </server>
  <!-- harbor -->
  <server>
      <id>159.75.138.212:80</id>
      <username>admin</username>
      <password>garden520</password>
  </server>
  ```

> 构建并推送命令
  ```
  mvn clean package -Ddockerfile.useMavenSettingsForAuth=true dockerfile:push
  ```

## 客户端拉取镜像与运行容器

> 拉取镜像
  ```
  <!-- docker hub -->
  docker pull garden12138/elasticjob-lite-backend:1.0.0
  <!-- harbor -->
  docker pull 159.75.138.212:80/garden12138/elasticjob-lite-backend:1.0.0
  ```

> 运行容器
  ```
  <!-- docker hub -->
  docker run --name elasticjob-lite-backend --restart=always -d -e ZK_HOST=172.17.0.2 -e ZK_PORT=2181 garden12138/elasticjob-lite-backend:1.0.0
  <!-- harbor -->
  docker run --name elasticjob-lite-backend --restart=always -d -e ZK_HOST=172.17.0.2 -e ZK_PORT=2181 159.75.138.212:80/garden12138/elasticjob-lite-backend:1.0.0
  ```

## 参考文献
* [spotify问题](https://github.com/spotify/dockerfile-maven/issues/172)
* [docker push问题](https://stackoverflow.com/questions/41070528/docker-push-net-http-tls-handshake-timeout)
* [自定义构建shardingsphere-elasticjob-lite-ui](https://blog.csdn.net/weixin_45357522/article/details/122635467)
* [Running docker container : iptables: No chain/target/match by that name](https://stackoverflow.com/questions/31667160/running-docker-container-iptables-no-chain-target-match-by-that-name)
  ```
  sudo iptables -t filter -F
  sudo iptables -t filter -X
  systemctl restart docker
  ```