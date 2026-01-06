# 机器学习基础

机器学习是人工智能的核心技术之一，它使计算机能够从数据中学习，而无需明确编程。

## 什么是机器学习？

机器学习是让计算机从数据中自动学习模式和规律，并用于预测或决策的技术。

### 核心思想

> "如果一个计算机程序在任务 T 上的性能 P 随着经验 E 的增加而提高，那么可以说这个程序从经验 E 中学习了任务 T。" - Tom Mitchell

## 机器学习的类型

### 1. 监督学习（Supervised Learning）

使用标注数据训练模型，学习输入到输出的映射关系。

#### 分类问题

预测离散的类别标签：

```python
from sklearn import datasets
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score

# 加载数据
iris = datasets.load_iris()
X, y = iris.data, iris.target

# 划分训练集和测试集
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# 训练模型
model = RandomForestClassifier(n_estimators=100)
model.fit(X_train, y_train)

# 预测
y_pred = model.predict(X_test)
accuracy = accuracy_score(y_test, y_pred)
print(f"准确率: {accuracy:.2%}")
```

**常见算法**：
- **决策树**：易于理解和解释
- **随机森林**：多个决策树的集成
- **支持向量机（SVM）**：强大的分类器
- **逻辑回归**：线性分类器
- **K-近邻（KNN）**：基于距离的分类

#### 回归问题

预测连续的数值：

```python
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_squared_error
import numpy as np

# 生成示例数据
X = np.array([[1], [2], [3], [4], [5]])
y = np.array([2, 4, 6, 8, 10])

# 训练模型
model = LinearRegression()
model.fit(X, y)

# 预测
X_new = np.array([[6]])
y_pred = model.predict(X_new)
print(f"预测值: {y_pred[0]}")  # 输出: 12.0
```

**常见算法**：
- **线性回归**：最简单的回归方法
- **多项式回归**：处理非线性关系
- **岭回归**：带正则化的线性回归
- **Lasso 回归**：特征选择

### 2. 无监督学习（Unsupervised Learning）

从未标注的数据中发现隐藏的模式和结构。

#### 聚类

将相似的数据点分组：

```python
from sklearn.cluster import KMeans
import numpy as np

# 生成示例数据
X = np.random.rand(100, 2)

# 聚类
kmeans = KMeans(n_clusters=3, random_state=42)
kmeans.fit(X)

# 获取聚类结果
labels = kmeans.labels_
centers = kmeans.cluster_centers_

print(f"聚类中心: {centers}")
```

**常见算法**：
- **K-Means**：最常用的聚类算法
- **DBSCAN**：基于密度的聚类
- **层次聚类**：构建聚类树

#### 降维

减少数据的维度，保留主要信息：

```python
from sklearn.decomposition import PCA
import numpy as np

# 生成示例数据
X = np.random.rand(100, 10)

# 降维到 2 维
pca = PCA(n_components=2)
X_reduced = pca.fit_transform(X)

print(f"原始维度: {X.shape}")
print(f"降维后: {X_reduced.shape}")
```

**常见算法**：
- **PCA（主成分分析）**：线性降维
- **t-SNE**：非线性降维，可视化
- **自编码器**：神经网络降维

### 3. 强化学习（Reinforcement Learning）

通过与环境交互来学习最优策略。

**核心概念**：
- **Agent（智能体）**：学习的主体
- **Environment（环境）**：Agent 交互的世界
- **State（状态）**：环境的当前情况
- **Action（动作）**：Agent 可以执行的操作
- **Reward（奖励）**：执行动作后获得的反馈
- **Policy（策略）**：从状态到动作的映射

```python
# 示例：简单的 Q-Learning
import numpy as np

# Q 表：状态-动作值函数
Q = np.zeros((num_states, num_actions))

# Q-Learning 更新规则
def q_learning_update(state, action, reward, next_state, alpha=0.1, gamma=0.9):
    current_q = Q[state, action]
    max_next_q = np.max(Q[next_state])
    new_q = current_q + alpha * (reward + gamma * max_next_q - current_q)
    Q[state, action] = new_q
```

## 机器学习工作流程

### 1. 问题定义

- 明确要解决的问题
- 确定输入和输出
- 定义成功标准

### 2. 数据收集

- 收集相关数据
- 确保数据质量
- 处理缺失值和异常值

### 3. 数据预处理

```python
from sklearn.preprocessing import StandardScaler, LabelEncoder
from sklearn.impute import SimpleImputer

# 处理缺失值
imputer = SimpleImputer(strategy='mean')
X_imputed = imputer.fit_transform(X)

# 标准化
scaler = StandardScaler()
X_scaled = scaler.fit_transform(X_imputed)

# 编码分类变量
encoder = LabelEncoder()
y_encoded = encoder.fit_transform(y)
```

### 4. 特征工程

- **特征选择**：选择重要特征
- **特征变换**：创建新特征
- **特征缩放**：标准化或归一化

### 5. 模型选择

根据问题类型选择合适的算法：

| 问题类型 | 推荐算法 |
|---------|---------|
| 二分类 | 逻辑回归、随机森林、SVM |
| 多分类 | 随机森林、XGBoost、神经网络 |
| 回归 | 线性回归、随机森林、XGBoost |
| 聚类 | K-Means、DBSCAN |
| 降维 | PCA、t-SNE |

### 6. 模型训练

```python
from sklearn.model_selection import cross_val_score

# 交叉验证
scores = cross_val_score(model, X_train, y_train, cv=5)
print(f"交叉验证得分: {scores.mean():.2f} (+/- {scores.std() * 2:.2f})")

# 训练模型
model.fit(X_train, y_train)
```

### 7. 模型评估

```python
from sklearn.metrics import classification_report, confusion_matrix

# 预测
y_pred = model.predict(X_test)

# 分类报告
print(classification_report(y_test, y_pred))

# 混淆矩阵
print(confusion_matrix(y_test, y_pred))
```

### 8. 模型优化

- **超参数调优**：使用网格搜索或随机搜索
- **集成方法**：组合多个模型
- **正则化**：防止过拟合

```python
from sklearn.model_selection import GridSearchCV

# 定义参数网格
param_grid = {
    'n_estimators': [50, 100, 200],
    'max_depth': [3, 5, 7]
}

# 网格搜索
grid_search = GridSearchCV(
    RandomForestClassifier(),
    param_grid,
    cv=5,
    scoring='accuracy'
)
grid_search.fit(X_train, y_train)

print(f"最佳参数: {grid_search.best_params_}")
print(f"最佳得分: {grid_search.best_score_}")
```

### 9. 模型部署

- 保存模型
- 创建 API 接口
- 监控模型性能

```python
import joblib

# 保存模型
joblib.dump(model, 'model.pkl')

# 加载模型
model = joblib.load('model.pkl')

# 预测
prediction = model.predict(new_data)
```

## 常见问题

### 1. 过拟合（Overfitting）

模型在训练集上表现很好，但在测试集上表现差。

**解决方案**：
- 增加训练数据
- 减少模型复杂度
- 使用正则化
- 早停（Early Stopping）

### 2. 欠拟合（Underfitting）

模型在训练集和测试集上都表现不好。

**解决方案**：
- 增加模型复杂度
- 减少正则化
- 增加训练时间
- 特征工程

### 3. 数据不平衡

不同类别的样本数量差异很大。

**解决方案**：
- 过采样少数类
- 欠采样多数类
- 使用类别权重
- 使用 F1 分数等指标

## 评估指标

### 分类指标

- **准确率（Accuracy）**：正确预测的比例
- **精确率（Precision）**：预测为正例中真正为正例的比例
- **召回率（Recall）**：真正例中被正确预测的比例
- **F1 分数**：精确率和召回率的调和平均

### 回归指标

- **均方误差（MSE）**：预测误差的平方平均
- **均方根误差（RMSE）**：MSE 的平方根
- **平均绝对误差（MAE）**：预测误差的绝对平均
- **R² 分数**：模型解释的方差比例

## 总结

机器学习是 AI 的核心技术，包括监督学习、无监督学习和强化学习三大类型。掌握机器学习的基本概念和工作流程是深入学习 AI 的基础。

**下一步**：学习 [深度学习](deep-learning.md)，了解神经网络和深度学习的强大能力。
