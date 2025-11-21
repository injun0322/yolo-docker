FROM ubuntu:20.04

# 시간대 설정 프롬프트 방지
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    tzdata \
    git \
    build-essential \
    wget \
    python3 \
    python3-pip

# Darknet 설치
RUN git clone https://github.com/pjreddie/darknet /darknet
WORKDIR /darknet

# Makefile: OpenCV 사용 안함 (기본값 OPENCV=0)
# GPU 설정 그대로 유지
RUN sed -i 's/GPU=0/GPU=0/' Makefile

# 컴파일
RUN make

# YOLOv3 weights 다운로드
RUN wget https://data.pjreddie.com/files/yolov3.weights

# 실행용 스크립트 복사
COPY run.sh /run.sh
RUN chmod +x /run.sh

# 컨테이너 실행 시 실행될 엔트리포인트
ENTRYPOINT ["/run.sh"]
