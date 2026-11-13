# Sprint 7: Neural Network Fundamentals — Apple Grade Classifier


## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Neural Network Fundamentals |
| **Live Session Duration** | 1.5 – 1.75 hours (90–105 minutes) |
| **Dataset** | `apple_quality.csv` (4,000 physical sensor readings) |
| **Tools Required** | Python 3, Jupyter Notebook, PyTorch (`torch`), scikit-learn, pandas, matplotlib, seaborn |
| **Difficulty** | Intermediate (Freshers entering Deep Learning) |

## 🎯 Project Mission
You are a **Machine Learning Engineer at an AgTech Food Processing Facility**. Conveyor belts transport thousands of freshly harvested apples every hour. Manual fruit grading is slow, inconsistent, and cost-prohibitive. Automated sensor stations on the conveyor measure 7 physical characteristics: **Size, Weight, Sweetness, Crunchiness, Juiciness, Ripeness, and Acidity**.

Your objective is to design, train, and deploy an **Artificial Neural Network (Multi-Layer Perceptron)** to classify incoming apples as **Good** or **Bad** with high accuracy in real time.

## 📂 Files in This Sprint
| File | Description |
|------|-------------|
| `Sprint7_Solution_Simplified.ipynb` | Executable solution notebook covering PyTorch MLP architecture and conveyor inference |
| `data/apple_quality.csv` | 4,000 apple sensor records with physical measurements and quality labels |
| `README.md` | This file |

## 🗂️ Dataset Columns
| Column | Description | Type |
|--------|-------------|------|
| `A_id` | Unique identification number for each apple sample | Integer |
| `Size` | Physical fruit diameter measurement (normalized) | Float |
| `Weight` | Physical mass/weight measurement (normalized) | Float |
| `Sweetness` | Brix sweetness reading from optical sensor | Float |
| `Crunchiness` | Firmness reading from acoustic impact sensor | Float |
| `Juiciness` | Moisture content from optical reflectance | Float |
| `Ripeness` | Color spectrum ripeness index | Float |
| `Acidity` | Chemical pH acidity indicator | Float |
| `Quality` | Quality grade label: `good` or `bad` | Categorical / Binary |

## ⏱️ Lecture Timeline (90–105 min)
| Time | Section | What You'll Cover |
|------|---------|-------------------|
| 0–12 min | **Q1: Dataset Loading & Sensor Audit** | Load telemetry, audit distributions, check target balance |
| 12–24 min | **Q2: Scaling & Gradient Convergence** | Why unscaled inputs distort loss surfaces, `StandardScaler` |
| 24–36 min | **Q3: PyTorch Tensors & DataLoaders** | Tensor concepts, Mini-Batch loading (`batch_size=32`), shuffling |
| 36–52 min | **Q4: MLP Architecture Design** | Input (7) -> Dense (32, ReLU) -> Dense (16, ReLU) -> Output (1, Sigmoid) |
| 52–65 min | **Q5: Loss Function & Optimizer** | Binary Cross-Entropy Loss formula, Adam optimizer with learning rate |
| 65–80 min | **Q6: The Deep Learning Training Loop** | 4-step loop: forward, loss, backward, step; plot convergence curves |
| 80–92 min | **Q7: Holdout Test Evaluation** | Confusion Matrix, Classification Report, Precision, Recall, F1 |
| 92–105 min | **Q8: Real-Time Conveyor Inference** | Single-sample inference function, sorting logic, industrial takeaways |

## 🚀 Setup Instructions
```bash
pip install torch pandas numpy scikit-learn matplotlib seaborn
```
Open `Sprint7_Solution_Simplified.ipynb` and run all cells sequentially.

## 📌 Key Deep Learning Concepts Covered
- **The Artificial Neuron**: Linear combination ($z = \sum w_i x_i + b$) followed by non-linear activation.
- **Activation Functions**: Why **ReLU** ($f(x) = \max(0, x)$) prevents vanishing gradients in hidden layers, and **Sigmoid** ($f(z) = \frac{1}{1 + e^{-z}}$) outputs probabilities.
- **Backpropagation**: Applying the calculus chain rule ($\frac{\partial L}{\partial w} = \frac{\partial L}{\partial y} \frac{\partial y}{\partial z} \frac{\partial z}{\partial w}$) to compute synaptic weight updates.
- **Adam Optimizer**: Combining momentum with adaptive root mean square scaling for smooth loss descent.
- **Batching & Epochs**: How mini-batch gradient descent balances computational throughput with stochastic regularization.
