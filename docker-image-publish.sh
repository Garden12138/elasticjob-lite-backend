#!/bin/bash
IMAGE_NAME=$(cat image-name)
docker push ${IMAGE_NAME}