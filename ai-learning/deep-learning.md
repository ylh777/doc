# 深度学习

深度学习是机器学习的一个子领域，使用多层神经网络来学习数据的表示。

## 什么是深度学习？

深度学习使用具有多个隐藏层的神经网络来学习数据的层次化表示。

### 核心特点

- **多层结构**：通过多个隐藏层学习复杂特征
- **端到端学习**：直接从原始数据到最终输出
- **自动特征提取**：无需手工设计特征

## 神经网络基础

### 感知机（Perceptron）

最简单的神经网络单元：

```python
import numpy as np

class Perceptron:
    def __init__(self, learning_rate=0.01):
        self.learning_rate = learning_rate
        self.weights = None
        self.bias = 0
    
    def fit(self, X, y, epochs=100):
        n_samples, n_features = X.shape
        self.weights = np.zeros(n_features)
        
        for epoch in range(epochs):
            for i in range(n_samples):
                # 前向传播
                linear_output = np.dot(X[i], self.weights) + self.bias
                prediction = self.activate(linear_output)
                
                # 更新权重
                update = self.learning_rate * (y[i] - prediction)
                self.weights += update * X[i]
                self.bias += update
    
    def activate(self, x):
        return 1 if x >= 0 else 0
    
    def predict(self, X):
        linear_output = np.dot(X, self.weights) + self.bias
        return [self.activate(x) for x in linear_output]
```

### 多层感知机（MLP）

具有多个隐藏层的神经网络：

```python
import torch
import torch.nn as nn
import torch.optim as optim

class MLP(nn.Module):
    def __init__(self, input_size, hidden_size, output_size):
        super(MLP, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size)
        self.fc3 = nn.Linear(hidden_size, output_size)
        self.relu = nn.ReLU()
        self.dropout = nn.Dropout(0.2)
    
    def forward(self, x):
        x = self.relu(self.fc1(x))
        x = self.dropout(x)
        x = self.relu(self.fc2(x))
        x = self.dropout(x)
        x = self.fc3(x)
        return x

# 使用示例
model = MLP(input_size=784, hidden_size=128, output_size=10)
criterion = nn.CrossEntropyLoss()
optimizer = optim.Adam(model.parameters(), lr=0.001)
```

## 激活函数

激活函数引入非线性，使神经网络能够学习复杂模式。

### 常用激活函数

```python
import torch
import torch.nn as nn
import matplotlib.pyplot as plt
import numpy as np

# ReLU（最常用）
relu = nn.ReLU()
x = torch.linspace(-5, 5, 100)
y_relu = relu(x)

# Sigmoid
sigmoid = nn.Sigmoid()
y_sigmoid = sigmoid(x)

# Tanh
tanh = nn.Tanh()
y_tanh = tanh(x)

# Leaky ReLU
leaky_relu = nn.LeakyReLU(0.1)
y_leaky = leaky_relu(x)
```

**选择建议**：
- **ReLU**：大多数情况下的默认选择
- **Sigmoid**：二分类输出层
- **Tanh**：隐藏层（已较少使用）
- **Leaky ReLU**：解决 ReLU 的"死亡"问题

## 损失函数

损失函数衡量模型预测与真实值的差距。

### 分类任务

```python
# 交叉熵损失（多分类）
criterion = nn.CrossEntropyLoss()

# 二元交叉熵（二分类）
criterion = nn.BCEWithLogitsLoss()

# 示例
output = model(input)
loss = criterion(output, target)
```

### 回归任务

```python
# 均方误差
criterion = nn.MSELoss()

# 平均绝对误差
criterion = nn.L1Loss()

# 示例
output = model(input)
loss = criterion(output, target)
```

## 优化器

优化器用于更新模型参数，最小化损失函数。

### 常用优化器

```python
import torch.optim as optim

# 随机梯度下降（SGD）
optimizer = optim.SGD(model.parameters(), lr=0.01, momentum=0.9)

# Adam（最常用）
optimizer = optim.Adam(model.parameters(), lr=0.001)

# AdamW（改进的 Adam）
optimizer = optim.AdamW(model.parameters(), lr=0.001, weight_decay=0.01)

# RMSprop
optimizer = optim.RMSprop(model.parameters(), lr=0.001)
```

### 学习率调度

```python
# 阶梯衰减
scheduler = optim.lr_scheduler.StepLR(optimizer, step_size=30, gamma=0.1)

# 余弦退火
scheduler = optim.lr_scheduler.CosineAnnealingLR(optimizer, T_max=100)

# 使用
for epoch in range(num_epochs):
    train(...)
    scheduler.step()
```

## 卷积神经网络（CNN）

CNN 特别适合处理图像数据。

### CNN 结构

```python
import torch.nn as nn

class CNN(nn.Module):
    def __init__(self, num_classes=10):
        super(CNN, self).__init__()
        # 卷积层
        self.conv1 = nn.Conv2d(3, 32, kernel_size=3, padding=1)
        self.conv2 = nn.Conv2d(32, 64, kernel_size=3, padding=1)
        self.conv3 = nn.Conv2d(64, 128, kernel_size=3, padding=1)
        
        # 池化层
        self.pool = nn.MaxPool2d(2, 2)
        
        # 全连接层
        self.fc1 = nn.Linear(128 * 4 * 4, 512)
        self.fc2 = nn.Linear(512, num_classes)
        
        self.relu = nn.ReLU()
        self.dropout = nn.Dropout(0.5)
    
    def forward(self, x):
        # 卷积块 1
        x = self.pool(self.relu(self.conv1(x)))
        
        # 卷积块 2
        x = self.pool(self.relu(self.conv2(x)))
        
        # 卷积块 3
        x = self.pool(self.relu(self.conv3(x)))
        
        # 展平
        x = x.view(-1, 128 * 4 * 4)
        
        # 全连接层
        x = self.dropout(self.relu(self.fc1(x)))
        x = self.fc2(x)
        
        return x
```

### CNN 核心概念

- **卷积层**：提取局部特征
- **池化层**：降低维度，减少参数
- **全连接层**：最终分类或回归

## 循环神经网络（RNN）

RNN 适合处理序列数据。

### LSTM（长短期记忆网络）

```python
import torch.nn as nn

class LSTM(nn.Module):
    def __init__(self, input_size, hidden_size, num_layers, num_classes):
        super(LSTM, self).__init__()
        self.hidden_size = hidden_size
        self.num_layers = num_layers
        
        self.lstm = nn.LSTM(input_size, hidden_size, num_layers, 
                           batch_first=True, dropout=0.2)
        self.fc = nn.Linear(hidden_size, num_classes)
    
    def forward(self, x):
        # LSTM 前向传播
        out, (h_n, c_n) = self.lstm(x)
        
        # 使用最后一个时间步的输出
        out = self.fc(out[:, -1, :])
        return out
```

### GRU（门控循环单元）

```python
class GRU(nn.Module):
    def __init__(self, input_size, hidden_size, num_layers, num_classes):
        super(GRU, self).__init__()
        self.gru = nn.GRU(input_size, hidden_size, num_layers, 
                          batch_first=True, dropout=0.2)
        self.fc = nn.Linear(hidden_size, num_classes)
    
    def forward(self, x):
        out, h_n = self.gru(x)
        out = self.fc(out[:, -1, :])
        return out
```

## Transformer

Transformer 架构是当前 NLP 和 CV 领域的主流架构。

### 自注意力机制

```python
import torch
import torch.nn as nn
import math

class MultiHeadAttention(nn.Module):
    def __init__(self, d_model, num_heads):
        super(MultiHeadAttention, self).__init__()
        self.d_model = d_model
        self.num_heads = num_heads
        self.d_k = d_model // num_heads
        
        self.W_q = nn.Linear(d_model, d_model)
        self.W_k = nn.Linear(d_model, d_model)
        self.W_v = nn.Linear(d_model, d_model)
        self.W_o = nn.Linear(d_model, d_model)
    
    def scaled_dot_product_attention(self, Q, K, V, mask=None):
        scores = torch.matmul(Q, K.transpose(-2, -1)) / math.sqrt(self.d_k)
        
        if mask is not None:
            scores = scores.masked_fill(mask == 0, -1e9)
        
        attention_weights = torch.softmax(scores, dim=-1)
        output = torch.matmul(attention_weights, V)
        return output, attention_weights
    
    def forward(self, query, key, value, mask=None):
        batch_size = query.size(0)
        
        Q = self.W_q(query).view(batch_size, -1, self.num_heads, self.d_k).transpose(1, 2)
        K = self.W_k(key).view(batch_size, -1, self.num_heads, self.d_k).transpose(1, 2)
        V = self.W_v(value).view(batch_size, -1, self.num_heads, self.d_k).transpose(1, 2)
        
        attention_output, attention_weights = self.scaled_dot_product_attention(Q, K, V, mask)
        
        attention_output = attention_output.transpose(1, 2).contiguous().view(
            batch_size, -1, self.d_model
        )
        
        output = self.W_o(attention_output)
        return output
```

## 训练技巧

### 1. 批量归一化

```python
self.bn1 = nn.BatchNorm2d(32)
x = self.bn1(x)
```

### 2. Dropout

```python
self.dropout = nn.Dropout(0.5)
x = self.dropout(x)
```

### 3. 数据增强

```python
from torchvision import transforms

train_transform = transforms.Compose([
    transforms.RandomHorizontalFlip(),
    transforms.RandomRotation(10),
    transforms.ColorJitter(brightness=0.2, contrast=0.2),
    transforms.ToTensor(),
    transforms.Normalize(mean=[0.485, 0.456, 0.406], 
                        std=[0.229, 0.224, 0.225])
])
```

### 4. 早停（Early Stopping）

```python
best_loss = float('inf')
patience = 10
patience_counter = 0

for epoch in range(num_epochs):
    val_loss = validate(model, val_loader)
    
    if val_loss < best_loss:
        best_loss = val_loss
        torch.save(model.state_dict(), 'best_model.pth')
        patience_counter = 0
    else:
        patience_counter += 1
        if patience_counter >= patience:
            print("Early stopping!")
            break
```

### 5. 梯度裁剪

```python
torch.nn.utils.clip_grad_norm_(model.parameters(), max_norm=1.0)
```

## 迁移学习

使用预训练模型进行迁移学习：

```python
import torchvision.models as models

# 加载预训练模型
model = models.resnet18(pretrained=True)

# 冻结卷积层
for param in model.parameters():
    param.requires_grad = False

# 替换分类层
num_features = model.fc.in_features
model.fc = nn.Linear(num_features, num_classes)

# 只训练分类层
optimizer = optim.Adam(model.fc.parameters(), lr=0.001)
```

## 深度学习框架

### PyTorch

```python
import torch
import torch.nn as nn

# 定义模型
model = nn.Sequential(
    nn.Linear(784, 128),
    nn.ReLU(),
    nn.Linear(128, 10)
)

# 训练
optimizer = torch.optim.Adam(model.parameters())
loss_fn = nn.CrossEntropyLoss()

for epoch in range(num_epochs):
    for batch_x, batch_y in dataloader:
        optimizer.zero_grad()
        output = model(batch_x)
        loss = loss_fn(output, batch_y)
        loss.backward()
        optimizer.step()
```

### TensorFlow/Keras

```python
import tensorflow as tf
from tensorflow import keras

# 定义模型
model = keras.Sequential([
    keras.layers.Dense(128, activation='relu', input_shape=(784,)),
    keras.layers.Dense(10, activation='softmax')
])

# 编译
model.compile(
    optimizer='adam',
    loss='sparse_categorical_crossentropy',
    metrics=['accuracy']
)

# 训练
model.fit(X_train, y_train, epochs=10, validation_data=(X_val, y_val))
```

## 总结

深度学习通过多层神经网络学习数据的层次化表示，在图像、语音、自然语言等领域取得了突破性进展。掌握深度学习的基本概念和常用架构是深入学习 AI 的关键。

**下一步**：
- 学习 [自然语言处理](nlp.md)，了解 NLP 技术和 Transformer 应用
- 学习 [计算机视觉](computer-vision.md)，了解图像处理技术
- 查看 [实践指南](practical-guide.md)，动手实践深度学习项目
