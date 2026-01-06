# 自然语言处理（NLP）

自然语言处理是 AI 的一个重要分支，致力于让计算机理解和生成人类语言。

## 什么是 NLP？

自然语言处理（Natural Language Processing，NLP）是计算机科学、人工智能和语言学领域的交叉学科，旨在让计算机能够理解、解释和生成人类语言。

## NLP 的主要任务

### 1. 文本分类

将文本分配到预定义的类别中。

**应用场景**：
- 垃圾邮件检测
- 情感分析
- 新闻分类
- 意图识别

**示例代码**：

```python
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.naive_bayes import MultinomialNB
from sklearn.pipeline import Pipeline

# 构建分类管道
text_clf = Pipeline([
    ('tfidf', TfidfVectorizer()),
    ('clf', MultinomialNB())
])

# 训练
text_clf.fit(X_train, y_train)

# 预测
predictions = text_clf.predict(X_test)
```

### 2. 命名实体识别（NER）

识别文本中的实体（人名、地名、组织等）。

**示例**：
```
输入：苹果公司位于加利福尼亚州库比蒂诺。
输出：[苹果公司: 组织] [加利福尼亚州: 地点] [库比蒂诺: 地点]
```

**使用 spaCy**：

```python
import spacy

nlp = spacy.load("zh_core_web_sm")
doc = nlp("苹果公司位于加利福尼亚州库比蒂诺。")

for ent in doc.ents:
    print(f"{ent.text}: {ent.label_}")
```

### 3. 文本生成

生成连贯的文本内容。

**应用场景**：
- 聊天机器人
- 内容创作
- 代码生成
- 翻译

**使用 GPT 风格模型**：

```python
from transformers import GPT2LMHeadModel, GPT2Tokenizer

tokenizer = GPT2Tokenizer.from_pretrained('gpt2')
model = GPT2LMHeadModel.from_pretrained('gpt2')

# 生成文本
input_text = "人工智能是"
input_ids = tokenizer.encode(input_text, return_tensors='pt')
output = model.generate(input_ids, max_length=100, num_return_sequences=1)
generated_text = tokenizer.decode(output[0], skip_special_tokens=True)
print(generated_text)
```

### 4. 机器翻译

将一种语言的文本翻译成另一种语言。

**使用 Transformer**：

```python
from transformers import MarianMTModel, MarianTokenizer

model_name = "Helsinki-NLP/opus-mt-zh-en"
tokenizer = MarianTokenizer.from_pretrained(model_name)
model = MarianMTModel.from_pretrained(model_name)

# 翻译
text = "你好，世界！"
inputs = tokenizer(text, return_tensors="pt", padding=True)
translated = model.generate(**inputs)
translated_text = tokenizer.decode(translated[0], skip_special_tokens=True)
print(translated_text)  # "Hello, world!"
```

### 5. 问答系统

回答用户提出的问题。

**使用 BERT**：

```python
from transformers import BertForQuestionAnswering, BertTokenizer

model = BertForQuestionAnswering.from_pretrained('bert-base-chinese')
tokenizer = BertTokenizer.from_pretrained('bert-base-chinese')

question = "什么是人工智能？"
context = "人工智能是计算机科学的一个分支..."

inputs = tokenizer(question, context, return_tensors='pt')
outputs = model(**inputs)

answer_start = torch.argmax(outputs.start_logits)
answer_end = torch.argmax(outputs.end_logits) + 1
answer = tokenizer.convert_tokens_to_string(
    tokenizer.convert_ids_to_tokens(inputs['input_ids'][0][answer_start:answer_end])
)
```

## 文本预处理

### 1. 分词（Tokenization）

将文本分割成单词或子词。

```python
import jieba

# 中文分词
text = "自然语言处理是人工智能的重要分支"
tokens = jieba.cut(text)
print(list(tokens))

# 英文分词（使用 NLTK）
from nltk.tokenize import word_tokenize
text = "Natural language processing is important."
tokens = word_tokenize(text)
print(tokens)
```

### 2. 停用词移除

移除常见的无意义词汇。

```python
from nltk.corpus import stopwords
from nltk.tokenize import word_tokenize

stop_words = set(stopwords.words('english'))
text = "This is a sample sentence."
tokens = word_tokenize(text)
filtered_tokens = [w for w in tokens if w.lower() not in stop_words]
print(filtered_tokens)
```

### 3. 词干提取和词形还原

```python
from nltk.stem import PorterStemmer, WordNetLemmatizer

# 词干提取
stemmer = PorterStemmer()
words = ["running", "runner", "runs"]
stems = [stemmer.stem(word) for word in words]
print(stems)  # ['run', 'runner', 'run']

# 词形还原
lemmatizer = WordNetLemmatizer()
lemmas = [lemmatizer.lemmatize(word) for word in words]
print(lemmas)  # ['running', 'runner', 'run']
```

### 4. 文本向量化

将文本转换为数值向量。

**TF-IDF**：

```python
from sklearn.feature_extraction.text import TfidfVectorizer

corpus = [
    "I love machine learning",
    "Machine learning is great",
    "I love deep learning"
]

vectorizer = TfidfVectorizer()
X = vectorizer.fit_transform(corpus)
print(X.toarray())
```

**Word2Vec**：

```python
from gensim.models import Word2Vec

sentences = [["I", "love", "AI"], ["AI", "is", "great"]]
model = Word2Vec(sentences, vector_size=100, window=5, min_count=1)
word_vectors = model.wv
print(word_vectors['AI'])
```

## Transformer 架构

Transformer 是当前 NLP 的主流架构。

### 核心组件

1. **自注意力机制**：捕捉序列中的依赖关系
2. **位置编码**：为序列添加位置信息
3. **编码器-解码器结构**：处理输入和生成输出

### BERT（双向编码器表示）

BERT 使用双向 Transformer 编码器。

```python
from transformers import BertModel, BertTokenizer

tokenizer = BertTokenizer.from_pretrained('bert-base-chinese')
model = BertModel.from_pretrained('bert-base-chinese')

text = "自然语言处理"
inputs = tokenizer(text, return_tensors='pt')
outputs = model(**inputs)

# 获取句子表示
sentence_embedding = outputs.last_hidden_state[:, 0, :]
```

### GPT（生成式预训练 Transformer）

GPT 使用单向 Transformer 解码器。

```python
from transformers import GPT2LMHeadModel, GPT2Tokenizer

tokenizer = GPT2Tokenizer.from_pretrained('gpt2')
model = GPT2LMHeadModel.from_pretrained('gpt2')

prompt = "The future of AI is"
inputs = tokenizer.encode(prompt, return_tensors='pt')
outputs = model.generate(inputs, max_length=50, num_return_sequences=1)
print(tokenizer.decode(outputs[0]))
```

## 大语言模型（LLM）

### ChatGPT / GPT-4

使用 OpenAI API：

```python
import openai

openai.api_key = "your-api-key"

response = openai.ChatCompletion.create(
    model="gpt-3.5-turbo",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "什么是人工智能？"}
    ]
)

print(response.choices[0].message.content)
```

### 开源 LLM

**使用 LLaMA**：

```python
from transformers import LlamaForCausalLM, LlamaTokenizer

tokenizer = LlamaTokenizer.from_pretrained("meta-llama/Llama-2-7b")
model = LlamaForCausalLM.from_pretrained("meta-llama/Llama-2-7b")

inputs = tokenizer("Hello, how are you?", return_tensors="pt")
outputs = model.generate(**inputs, max_length=50)
print(tokenizer.decode(outputs[0]))
```

## 实际应用

### 1. 情感分析

```python
from transformers import pipeline

sentiment_analyzer = pipeline("sentiment-analysis", 
                              model="nlptown/bert-base-multilingual-uncased-sentiment")

text = "I love this product!"
result = sentiment_analyzer(text)
print(result)
```

### 2. 文本摘要

```python
from transformers import pipeline

summarizer = pipeline("summarization", model="facebook/bart-large-cnn")

text = """
人工智能是计算机科学的一个分支，旨在创建能够执行通常需要人类智能的任务的系统。
机器学习是人工智能的核心技术之一，它使计算机能够从数据中学习。
深度学习使用多层神经网络来学习数据的表示。
"""

summary = summarizer(text, max_length=50, min_length=30)
print(summary[0]['summary_text'])
```

### 3. 命名实体识别

```python
from transformers import pipeline

ner = pipeline("ner", model="dbmdz/bert-large-cased-finetuned-conll03-english")

text = "Apple Inc. is located in Cupertino, California."
entities = ner(text)
print(entities)
```

## NLP 工具和库

### 1. NLTK

```python
import nltk
nltk.download('punkt')
nltk.download('stopwords')

from nltk.tokenize import word_tokenize
from nltk.corpus import stopwords

text = "This is a sample text."
tokens = word_tokenize(text)
print(tokens)
```

### 2. spaCy

```python
import spacy

nlp = spacy.load("en_core_web_sm")
doc = nlp("Apple is looking at buying U.K. startup for $1 billion")

for token in doc:
    print(token.text, token.pos_, token.dep_)
```

### 3. Transformers（Hugging Face）

```python
from transformers import pipeline

# 使用预训练模型
classifier = pipeline("text-classification")
ner = pipeline("ner")
qa = pipeline("question-answering")
```

### 4. Gensim

```python
from gensim.models import Word2Vec, Doc2Vec

# Word2Vec
model = Word2Vec(sentences, vector_size=100, window=5, min_count=1)

# Doc2Vec
model = Doc2Vec(documents, vector_size=100, window=5, min_count=1)
```

## 评估指标

### 分类任务

- **准确率（Accuracy）**
- **精确率（Precision）**
- **召回率（Recall）**
- **F1 分数**

### 生成任务

- **BLEU 分数**：评估翻译质量
- **ROUGE 分数**：评估摘要质量
- **困惑度（Perplexity）**：评估语言模型

## 挑战和未来方向

### 当前挑战

1. **多语言支持**：处理不同语言的差异
2. **上下文理解**：理解长文本和复杂语境
3. **常识推理**：结合常识知识进行推理
4. **偏见和公平性**：减少模型中的偏见

### 未来方向

1. **多模态 AI**：结合文本、图像、语音
2. **更高效的模型**：减少计算资源需求
3. **可解释性**：提高模型可解释性
4. **领域适应**：快速适应新领域

## 总结

自然语言处理是 AI 的重要分支，Transformer 架构和大语言模型的发展推动了 NLP 的快速发展。掌握 NLP 的基本概念和常用技术，能够帮助你构建强大的文本处理应用。

**下一步**：
- 学习 [计算机视觉](computer-vision.md)，了解图像处理技术
- 查看 [实践指南](practical-guide.md)，动手实践 NLP 项目
- 学习 [学习资源](resources.md)，获取更多学习材料
