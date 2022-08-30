## 使用docker-maven插件构建

> .m2/setting.xml文件添加spotify插件组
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
  docker login -u garden12138 -p garden520pzq
  docker push garden12138/elasticjob-lite-backend:1.0-SNAPSHOT
  <!-- harbor -->
  docker login 159.75.138.212:80 -u admin -p garden520
  docker push 159.75.138.212:80/garden12138/elasticjob-lite-backend:1.0-SNAPSHOT
  ```

## docker镜像一键构建、推送

> .m2/setting.xml文件添加远程镜像仓库
  ```
  <!-- docker hub -->
  <server>
      <id>docker.io</id>
      <username>garden12138</username>
      <password>garden520pzq</password>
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
  docker pull garden12138/elasticjob-lite-backend:1.0-SNAPSHOT
  <!-- harbor -->
  docker pull 159.75.138.212:80/garden12138/elasticjob-lite-backend:1.0-SNAPSHOT
  ```

> 运行容器
  ```
  <!-- docker hub -->
  docker run --name elasticjob-lite-backend --restart=always -d -e ZK_HOST=172.17.0.2 -e ZK_PORT=2181 garden12138/elasticjob-lite-backend:1.0-SNAPSHOT
  <!-- harbor -->
  docker run --name elasticjob-lite-backend --restart=always -d -e ZK_HOST=172.17.0.2 -e ZK_PORT=2181 159.75.138.212:80/garden12138/elasticjob-lite-backend:1.0-SNAPSHOT
  ```

## 问题解决参考
* [spotify问题](https://github.com/spotify/dockerfile-maven/issues/172)
* [docker push问题](https://stackoverflow.com/questions/41070528/docker-push-net-http-tls-handshake-timeout)