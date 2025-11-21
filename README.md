# YOLOv3 Docker Packaging Project

This project packages the **Darknet YOLOv3 object detection system** into a Docker container.  
The container accepts an image URL, downloads the image, and performs object detection using YOLOv3.

---

## 🚀 1. How to Build the Docker Image

```bash
docker build -t injun0322/yolov3 .
```

This builds the YOLOv3 environment with Darknet, weights, and the `run.sh` script.

---

## 🖼 2. How to Run YOLOv3 Detection

You can run object detection on any publicly accessible image URL.

```bash
docker run injun0322/yolov3 <image_url>
```

### Example

```bash
docker run injun0322/yolov3 https://upload.wikimedia.org/wikipedia/commons/4/45/A_small_cup_of_coffee.JPG
```

Example output:

```
Loading weights from yolov3.weights...Done!
input.jpg: Predicted in 7.9 seconds.
cup: 99%
diningtable: 94%
spoon: 98%
```

---

## 📦 3. Project Structure

```
yolo-docker/
 ├── Dockerfile      # YOLOv3 Docker build instructions
 ├── run.sh          # Script that downloads an image and runs YOLOv3
 └── README.md       # Project documentation
```

---

## 🔗 4. Useful Links

- **Docker Hub Image**  
  https://hub.docker.com/r/injun0322/yolov3

- **GitGitHub Repository**  
  https://github.com/injun0322/yolo-docker

- **Darknet Repository**  
  https://github.com/pjreddie/darknet

- **YOLOv3 Paper (ArXiv)**  
  https://arxiv.org/abs/1804.02767

- **YOLOv3 Installation Guide**  
  https://pjreddie.com/darknet/yolo/

---

## 📝 5. Notes

- This Docker image runs YOLOv3 in **CPU mode** (no GPU support).
- **OpenCV is disabled** to avoid dependency issues inside Ubuntu 20.04 containers.
- Image display is **not required** for this project; only console detection output is provided.
- The image downloads the given URL as `input.jpg` and performs detection on it.
