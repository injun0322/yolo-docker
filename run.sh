#!/bin/bash
set -e

IMG_URL=$1

if [ -z "$IMG_URL" ]; then
  echo "사용법: docker run <이미지이름> <이미지URL>"
  exit 1
fi

cd /darknet

# 이미지 다운로드
wget -O input.jpg "$IMG_URL"

# YOLOv3 객체 검출
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg -dont_show
