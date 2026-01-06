# 计算机视觉

计算机视觉（Computer Vision，CV）是让计算机理解和分析视觉信息（图像和视频）的技术。

## 什么是计算机视觉？

计算机视觉旨在让计算机能够像人类一样"看"和理解图像和视频内容。

### 核心任务

- **图像分类**：识别图像中的主要物体
- **目标检测**：定位图像中的多个物体
- **图像分割**：将图像分割成不同区域
- **人脸识别**：识别和验证人脸
- **图像生成**：生成新的图像

## 图像预处理

### 1. 图像加载和显示

```python
from PIL import Image
import matplotlib.pyplot as plt
import numpy as np

# 加载图像
img = Image.open('image.jpg')

# 转换为数组
img_array = np.array(img)

# 显示图像
plt.imshow(img_array)
plt.axis('off')
plt.show()
```

### 2. 图像变换

```python
from torchvision import transforms

# 定义变换
transform = transforms.Compose([
    transforms.Resize((224, 224)),
    transforms.RandomHorizontalFlip(),
    transforms.RandomRotation(10),
    transforms.ColorJitter(brightness=0.2, contrast=0.2),
    transforms.ToTensor(),
    transforms.Normalize(mean=[0.485, 0.456, 0.406], 
                        std=[0.229, 0.224, 0.225])
])

# 应用变换
img_tensor = transform(img)
```

### 3. 图像增强

```python
import cv2

# 读取图像
img = cv2.imread('image.jpg')

# 灰度化
gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

# 高斯模糊
blurred = cv2.GaussianBlur(img, (5, 5), 0)

# 边缘检测
edges = cv2.Canny(img, 100, 200)

# 直方图均衡化
equalized = cv2.equalizeHist(gray)
```

## 图像分类

使用 CNN 进行图像分类。

### 使用预训练模型

```python
import torch
import torchvision.models as models
from torchvision import transforms
from PIL import Image

# 加载预训练模型
model = models.resnet50(pretrained=True)
model.eval()

# 预处理
transform = transforms.Compose([
    transforms.Resize(256),
    transforms.CenterCrop(224),
    transforms.ToTensor(),
    transforms.Normalize(mean=[0.485, 0.456, 0.406], 
                        std=[0.229, 0.224, 0.225])
])

# 加载和预处理图像
img = Image.open('image.jpg')
img_tensor = transform(img).unsqueeze(0)

# 预测
with torch.no_grad():
    outputs = model(img_tensor)
    _, predicted = torch.max(outputs, 1)
    print(f"预测类别: {predicted.item()}")
```

### 自定义 CNN

```python
import torch.nn as nn

class CustomCNN(nn.Module):
    def __init__(self, num_classes=10):
        super(CustomCNN, self).__init__()
        self.features = nn.Sequential(
            # 第一个卷积块
            nn.Conv2d(3, 64, kernel_size=3, padding=1),
            nn.BatchNorm2d(64),
            nn.ReLU(inplace=True),
            nn.Conv2d(64, 64, kernel_size=3, padding=1),
            nn.BatchNorm2d(64),
            nn.ReLU(inplace=True),
            nn.MaxPool2d(2, 2),
            
            # 第二个卷积块
            nn.Conv2d(64, 128, kernel_size=3, padding=1),
            nn.BatchNorm2d(128),
            nn.ReLU(inplace=True),
            nn.Conv2d(128, 128, kernel_size=3, padding=1),
            nn.BatchNorm2d(128),
            nn.ReLU(inplace=True),
            nn.MaxPool2d(2, 2),
            
            # 第三个卷积块
            nn.Conv2d(128, 256, kernel_size=3, padding=1),
            nn.BatchNorm2d(256),
            nn.ReLU(inplace=True),
            nn.Conv2d(256, 256, kernel_size=3, padding=1),
            nn.BatchNorm2d(256),
            nn.ReLU(inplace=True),
            nn.MaxPool2d(2, 2),
        )
        
        self.classifier = nn.Sequential(
            nn.Dropout(0.5),
            nn.Linear(256 * 4 * 4, 512),
            nn.ReLU(inplace=True),
            nn.Dropout(0.5),
            nn.Linear(512, num_classes)
        )
    
    def forward(self, x):
        x = self.features(x)
        x = x.view(x.size(0), -1)
        x = self.classifier(x)
        return x
```

## 目标检测

检测图像中多个物体的位置和类别。

### YOLO（You Only Look Once）

```python
from ultralytics import YOLO

# 加载预训练模型
model = YOLO('yolov8n.pt')  # nano版本，速度快

# 检测
results = model('image.jpg')

# 显示结果
results[0].show()

# 获取检测框
for result in results:
    boxes = result.boxes
    for box in boxes:
        x1, y1, x2, y2 = box.xyxy[0].cpu().numpy()
        confidence = box.conf[0].cpu().numpy()
        cls = int(box.cls[0].cpu().numpy())
        print(f"类别: {cls}, 置信度: {confidence:.2f}, 位置: ({x1}, {y1}, {x2}, {y2})")
```

### Faster R-CNN

```python
import torchvision
from torchvision.models.detection import fasterrcnn_resnet50_fpn
from torchvision.models.detection.faster_rcnn import FastRCNNPredictor

# 加载预训练模型
model = fasterrcnn_resnet50_fpn(pretrained=True)
model.eval()

# 修改分类器（如果需要自定义类别数）
num_classes = 2  # 背景 + 你的类别数
in_features = model.roi_heads.box_predictor.cls_score.in_features
model.roi_heads.box_predictor = FastRCNNPredictor(in_features, num_classes)

# 预测
with torch.no_grad():
    predictions = model([img_tensor])
```

## 图像分割

将图像分割成不同的区域。

### 语义分割

```python
import torch
import torchvision.models.segmentation as segmentation

# 加载预训练模型
model = segmentation.deeplabv3_resnet50(pretrained=True)
model.eval()

# 预测
with torch.no_grad():
    output = model(img_tensor)['out']
    predictions = torch.argmax(output, dim=1)
```

### 实例分割（Mask R-CNN）

```python
from torchvision.models.detection import maskrcnn_resnet50_fpn

# 加载预训练模型
model = maskrcnn_resnet50_fpn(pretrained=True)
model.eval()

# 预测
with torch.no_grad():
    predictions = model([img_tensor])
    
    # 获取分割掩码
    for pred in predictions:
        masks = pred['masks']
        labels = pred['labels']
        scores = pred['scores']
```

## 人脸识别

### 使用 OpenCV

```python
import cv2

# 加载人脸检测器
face_cascade = cv2.CascadeClassifier('haarcascade_frontalface_default.xml')

# 读取图像
img = cv2.imread('photo.jpg')
gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)

# 检测人脸
faces = face_cascade.detectMultiScale(gray, 1.1, 4)

# 绘制检测框
for (x, y, w, h) in faces:
    cv2.rectangle(img, (x, y), (x+w, y+h), (255, 0, 0), 2)

cv2.imshow('Faces', img)
cv2.waitKey(0)
```

### 使用 face_recognition 库

```python
import face_recognition

# 加载图像
image = face_recognition.load_image_file("person.jpg")

# 检测人脸
face_locations = face_recognition.face_locations(image)
face_encodings = face_recognition.face_encodings(image, face_locations)

# 比较人脸
known_image = face_recognition.load_image_file("known_person.jpg")
known_encoding = face_recognition.face_encodings(known_image)[0]

results = face_recognition.compare_faces([known_encoding], face_encodings[0])
print(f"匹配结果: {results[0]}")
```

## 图像生成

### GAN（生成对抗网络）

```python
import torch
import torch.nn as nn

# 生成器
class Generator(nn.Module):
    def __init__(self, latent_dim=100):
        super(Generator, self).__init__()
        self.model = nn.Sequential(
            nn.Linear(latent_dim, 256),
            nn.LeakyReLU(0.2),
            nn.Linear(256, 512),
            nn.LeakyReLU(0.2),
            nn.Linear(512, 1024),
            nn.LeakyReLU(0.2),
            nn.Linear(1024, 784),
            nn.Tanh()
        )
    
    def forward(self, z):
        return self.model(z).view(-1, 1, 28, 28)

# 判别器
class Discriminator(nn.Module):
    def __init__(self):
        super(Discriminator, self).__init__()
        self.model = nn.Sequential(
            nn.Linear(784, 1024),
            nn.LeakyReLU(0.2),
            nn.Dropout(0.3),
            nn.Linear(1024, 512),
            nn.LeakyReLU(0.2),
            nn.Dropout(0.3),
            nn.Linear(512, 256),
            nn.LeakyReLU(0.2),
            nn.Dropout(0.3),
            nn.Linear(256, 1),
            nn.Sigmoid()
        )
    
    def forward(self, x):
        x = x.view(-1, 784)
        return self.model(x)
```

### Stable Diffusion

```python
from diffusers import StableDiffusionPipeline
import torch

# 加载模型
pipe = StableDiffusionPipeline.from_pretrained(
    "runwayml/stable-diffusion-v1-5",
    torch_dtype=torch.float16
)
pipe = pipe.to("cuda")

# 生成图像
prompt = "a beautiful landscape with mountains and lakes"
image = pipe(prompt).images[0]
image.save("generated_image.png")
```

## 视频处理

### 视频读取和处理

```python
import cv2

# 打开视频
cap = cv2.VideoCapture('video.mp4')

while cap.isOpened():
    ret, frame = cap.read()
    if not ret:
        break
    
    # 处理每一帧
    gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
    
    # 显示
    cv2.imshow('Video', gray)
    
    if cv2.waitKey(1) & 0xFF == ord('q'):
        break

cap.release()
cv2.destroyAllWindows()
```

### 视频目标跟踪

```python
import cv2

# 创建跟踪器
tracker = cv2.TrackerCSRT_create()

# 读取第一帧
cap = cv2.VideoCapture('video.mp4')
ret, frame = cap.read()

# 选择跟踪区域
bbox = cv2.selectROI(frame, False)
tracker.init(frame, bbox)

# 跟踪
while True:
    ret, frame = cap.read()
    if not ret:
        break
    
    success, bbox = tracker.update(frame)
    if success:
        x, y, w, h = [int(v) for v in bbox]
        cv2.rectangle(frame, (x, y), (x+w, y+h), (0, 255, 0), 2)
    
    cv2.imshow('Tracking', frame)
    if cv2.waitKey(1) & 0xFF == ord('q'):
        break
```

## 常用工具和库

### 1. OpenCV

```python
import cv2

# 读取图像
img = cv2.imread('image.jpg')

# 图像处理
gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
blurred = cv2.GaussianBlur(img, (5, 5), 0)
edges = cv2.Canny(img, 100, 200)

# 保存图像
cv2.imwrite('output.jpg', img)
```

### 2. PIL/Pillow

```python
from PIL import Image, ImageFilter, ImageEnhance

# 打开图像
img = Image.open('image.jpg')

# 图像操作
img = img.resize((224, 224))
img = img.rotate(45)
img = img.filter(ImageFilter.BLUR)
enhancer = ImageEnhance.Contrast(img)
img = enhancer.enhance(1.5)

# 保存
img.save('output.jpg')
```

### 3. scikit-image

```python
from skimage import io, filters, segmentation

# 读取图像
img = io.imread('image.jpg')

# 边缘检测
edges = filters.sobel(img)

# 图像分割
segments = segmentation.slic(img, n_segments=100)
```

## 应用场景

### 1. 医学影像

- X光片分析
- CT/MRI 图像处理
- 病理图像分析

### 2. 自动驾驶

- 道路检测
- 车辆识别
- 行人检测
- 交通标志识别

### 3. 安防监控

- 人脸识别
- 行为分析
- 异常检测

### 4. 工业检测

- 产品质量检测
- 缺陷识别
- 自动化质检

## 总结

计算机视觉是 AI 的重要分支，在图像分类、目标检测、图像分割等领域取得了显著进展。掌握计算机视觉的基本概念和常用技术，能够帮助你构建强大的视觉应用。

**下一步**：
- 查看 [实践指南](practical-guide.md)，动手实践计算机视觉项目
- 学习 [学习资源](resources.md)，获取更多学习材料
- 回顾 [深度学习](deep-learning.md)，深入理解 CNN 等架构
