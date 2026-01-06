# 实践指南

本指南将帮助你通过实际项目来巩固 AI 知识。

## 项目推荐

### 初学者项目

#### 1. 手写数字识别（MNIST）

**目标**：使用 CNN 识别手写数字（0-9）

**步骤**：

```python
import torch
import torch.nn as nn
import torch.optim as optim
from torchvision import datasets, transforms
from torch.utils.data import DataLoader

# 1. 数据加载
transform = transforms.Compose([
    transforms.ToTensor(),
    transforms.Normalize((0.1307,), (0.3081,))
])

train_dataset = datasets.MNIST('data', train=True, download=True, transform=transform)
test_dataset = datasets.MNIST('data', train=False, transform=transform)

train_loader = DataLoader(train_dataset, batch_size=64, shuffle=True)
test_loader = DataLoader(test_dataset, batch_size=64, shuffle=False)

# 2. 定义模型
class CNN(nn.Module):
    def __init__(self):
        super(CNN, self).__init__()
        self.conv1 = nn.Conv2d(1, 32, 3, 1)
        self.conv2 = nn.Conv2d(32, 64, 3, 1)
        self.dropout1 = nn.Dropout(0.25)
        self.dropout2 = nn.Dropout(0.5)
        self.fc1 = nn.Linear(9216, 128)
        self.fc2 = nn.Linear(128, 10)
    
    def forward(self, x):
        x = self.conv1(x)
        x = nn.functional.relu(x)
        x = self.conv2(x)
        x = nn.functional.relu(x)
        x = nn.functional.max_pool2d(x, 2)
        x = self.dropout1(x)
        x = torch.flatten(x, 1)
        x = self.fc1(x)
        x = nn.functional.relu(x)
        x = self.dropout2(x)
        x = self.fc2(x)
        return nn.functional.log_softmax(x, dim=1)

# 3. 训练
model = CNN()
criterion = nn.CrossEntropyLoss()
optimizer = optim.Adam(model.parameters(), lr=0.001)

for epoch in range(10):
    model.train()
    for batch_idx, (data, target) in enumerate(train_loader):
        optimizer.zero_grad()
        output = model(data)
        loss = criterion(output, target)
        loss.backward()
        optimizer.step()
    
    # 测试
    model.eval()
    correct = 0
    with torch.no_grad():
        for data, target in test_loader:
            output = model(data)
            pred = output.argmax(dim=1)
            correct += pred.eq(target).sum().item()
    
    print(f'Epoch {epoch}: 准确率 {100. * correct / len(test_loader.dataset):.2f}%')
```

#### 2. 垃圾邮件分类

**目标**：使用机器学习分类垃圾邮件

```python
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.naive_bayes import MultinomialNB
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score, classification_report

# 1. 准备数据
emails = [
    "恭喜您中奖了！点击链接领取奖品",
    "明天下午3点开会",
    "免费获取iPhone，立即点击",
    "项目进度报告已发送"
]
labels = [1, 0, 1, 0]  # 1=垃圾邮件, 0=正常邮件

# 2. 特征提取
vectorizer = TfidfVectorizer()
X = vectorizer.fit_transform(emails)

# 3. 训练
X_train, X_test, y_train, y_test = train_test_split(X, labels, test_size=0.2)
model = MultinomialNB()
model.fit(X_train, y_train)

# 4. 预测
y_pred = model.predict(X_test)
print(f"准确率: {accuracy_score(y_test, y_pred)}")
```

#### 3. 房价预测

**目标**：使用回归模型预测房价

```python
from sklearn.datasets import fetch_california_housing
from sklearn.ensemble import RandomForestRegressor
from sklearn.model_selection import train_test_split
from sklearn.metrics import mean_squared_error, r2_score

# 1. 加载数据
housing = fetch_california_housing()
X, y = housing.data, housing.target

# 2. 划分数据
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2)

# 3. 训练
model = RandomForestRegressor(n_estimators=100, random_state=42)
model.fit(X_train, y_train)

# 4. 预测
y_pred = model.predict(X_test)
print(f"RMSE: {mean_squared_error(y_test, y_pred, squared=False)}")
print(f"R²: {r2_score(y_test, y_pred)}")
```

### 中级项目

#### 1. 图像分类（CIFAR-10）

**目标**：分类10类图像

```python
import torch
import torchvision
import torchvision.transforms as transforms
import torch.nn as nn
import torch.optim as optim

# 1. 数据加载
transform = transforms.Compose([
    transforms.RandomHorizontalFlip(),
    transforms.RandomCrop(32, padding=4),
    transforms.ToTensor(),
    transforms.Normalize((0.4914, 0.4822, 0.4465), (0.2023, 0.1994, 0.2010))
])

trainset = torchvision.datasets.CIFAR10(root='./data', train=True, 
                                        download=True, transform=transform)
trainloader = torch.utils.data.DataLoader(trainset, batch_size=128, 
                                          shuffle=True, num_workers=2)

# 2. 使用预训练模型
import torchvision.models as models
model = models.resnet18(pretrained=True)
model.fc = nn.Linear(model.fc.in_features, 10)

# 3. 训练
criterion = nn.CrossEntropyLoss()
optimizer = optim.SGD(model.parameters(), lr=0.001, momentum=0.9)
scheduler = optim.lr_scheduler.StepLR(optimizer, step_size=30, gamma=0.1)

for epoch in range(100):
    running_loss = 0.0
    for i, data in enumerate(trainloader, 0):
        inputs, labels = data
        optimizer.zero_grad()
        outputs = model(inputs)
        loss = criterion(outputs, labels)
        loss.backward()
        optimizer.step()
    scheduler.step()
```

#### 2. 文本情感分析

**目标**：分析文本的情感倾向

```python
from transformers import pipeline, AutoTokenizer, AutoModelForSequenceClassification

# 使用预训练模型
sentiment_analyzer = pipeline("sentiment-analysis", 
                              model="nlptown/bert-base-multilingual-uncased-sentiment")

# 分析文本
texts = [
    "I love this product!",
    "This is terrible.",
    "It's okay, nothing special."
]

for text in texts:
    result = sentiment_analyzer(text)
    print(f"{text}: {result[0]['label']} (置信度: {result[0]['score']:.2f})")
```

#### 3. 目标检测

**目标**：检测图像中的物体

```python
from ultralytics import YOLO
from PIL import Image

# 加载模型
model = YOLO('yolov8n.pt')

# 检测
results = model('image.jpg')

# 显示结果
for result in results:
    result.show()
    result.save('output.jpg')
```

### 高级项目

#### 1. 聊天机器人

**目标**：构建一个简单的聊天机器人

```python
from transformers import AutoTokenizer, AutoModelForCausalLM

# 加载中文对话模型
tokenizer = AutoTokenizer.from_pretrained("THUDM/chatglm-6b", trust_remote_code=True)
model = AutoModelForCausalLM.from_pretrained("THUDM/chatglm-6b", trust_remote_code=True)

# 对话
def chat(query, history=[]):
    response, history = model.chat(tokenizer, query, history=history)
    return response, history

# 使用
history = []
while True:
    user_input = input("你: ")
    if user_input.lower() == 'quit':
        break
    response, history = chat(user_input, history)
    print(f"Bot: {response}")
```

#### 2. 图像生成

**目标**：使用 Stable Diffusion 生成图像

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
prompt = "a beautiful sunset over mountains, highly detailed, 4k"
image = pipe(prompt, num_inference_steps=50).images[0]
image.save("generated.png")
```

## 开发环境搭建

### 1. Python 环境

```bash
# 使用 conda
conda create -n ai-learning python=3.9
conda activate ai-learning

# 或使用 venv
python -m venv venv
source venv/bin/activate  # Linux/Mac
# venv\Scripts\activate  # Windows
```

### 2. 安装依赖

```bash
# 基础库
pip install numpy pandas matplotlib seaborn

# 机器学习
pip install scikit-learn

# 深度学习
pip install torch torchvision torchaudio

# NLP
pip install transformers nltk spacy

# 计算机视觉
pip install opencv-python pillow

# 工具
pip install jupyter notebook
```

### 3. Jupyter Notebook

```bash
# 启动 Jupyter
jupyter notebook

# 或使用 JupyterLab
pip install jupyterlab
jupyter lab
```

## 最佳实践

### 1. 代码组织

```
project/
├── data/
│   ├── raw/
│   ├── processed/
│   └── models/
├── src/
│   ├── models/
│   ├── utils/
│   └── train.py
├── notebooks/
│   └── exploration.ipynb
├── requirements.txt
└── README.md
```

### 2. 版本控制

```bash
# 初始化 Git
git init

# 创建 .gitignore
echo "*.pyc
__pycache__/
*.pth
*.pt
data/
models/
venv/
.env" > .gitignore

# 提交代码
git add .
git commit -m "Initial commit"
```

### 3. 实验跟踪

使用 MLflow 或 Weights & Biases：

```python
import mlflow

mlflow.set_experiment("my_experiment")

with mlflow.start_run():
    # 训练模型
    model.fit(X_train, y_train)
    
    # 记录参数
    mlflow.log_param("learning_rate", 0.001)
    mlflow.log_param("epochs", 100)
    
    # 记录指标
    accuracy = model.score(X_test, y_test)
    mlflow.log_metric("accuracy", accuracy)
    
    # 保存模型
    mlflow.sklearn.log_model(model, "model")
```

## 调试技巧

### 1. 检查数据

```python
# 检查数据形状
print(f"X shape: {X.shape}")
print(f"y shape: {y.shape}")

# 检查数据分布
import matplotlib.pyplot as plt
plt.hist(y, bins=50)
plt.show()

# 检查缺失值
print(X.isnull().sum())
```

### 2. 可视化训练过程

```python
import matplotlib.pyplot as plt

# 记录损失
train_losses = []
val_losses = []

# 训练循环中
for epoch in range(num_epochs):
    train_loss = train_one_epoch(...)
    val_loss = validate(...)
    
    train_losses.append(train_loss)
    val_losses.append(val_loss)

# 绘制
plt.plot(train_losses, label='Train')
plt.plot(val_losses, label='Validation')
plt.legend()
plt.show()
```

### 3. 模型检查

```python
# 检查模型参数
for name, param in model.named_parameters():
    print(f"{name}: {param.shape}")

# 检查梯度
for name, param in model.named_parameters():
    if param.grad is not None:
        print(f"{name} gradient: {param.grad.norm()}")
```

## 部署

### 1. 保存模型

```python
# PyTorch
torch.save(model.state_dict(), 'model.pth')

# scikit-learn
import joblib
joblib.dump(model, 'model.pkl')
```

### 2. 创建 API

使用 Flask：

```python
from flask import Flask, request, jsonify
import joblib

app = Flask(__name__)
model = joblib.load('model.pkl')

@app.route('/predict', methods=['POST'])
def predict():
    data = request.json
    prediction = model.predict([data['features']])
    return jsonify({'prediction': prediction[0]})

if __name__ == '__main__':
    app.run(debug=True)
```

### 3. 使用 Docker

```dockerfile
FROM python:3.9

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .
EXPOSE 5000

CMD ["python", "app.py"]
```

## 学习资源

- **Kaggle**：参加竞赛，学习最佳实践
- **GitHub**：查看开源项目
- **Papers with Code**：阅读论文和代码实现
- **Hugging Face**：使用预训练模型

## 总结

通过实际项目来学习 AI 是最有效的方法。从简单的项目开始，逐步挑战更复杂的任务，不断实践和总结，你会在 AI 学习的道路上越走越远。

**下一步**：
- 选择一个项目开始实践
- 查看 [学习资源](resources.md)，获取更多学习材料
- 加入 AI 社区，与其他学习者交流
