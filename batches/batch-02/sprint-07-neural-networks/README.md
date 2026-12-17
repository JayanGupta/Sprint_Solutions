# Batch 02 · Sprint 7 · Apple sensor data

[Notebook](Sprint7_Solution_Simplified.ipynb) · [Apple sensor data](data/apple_quality.csv) · [Requirements](../requirements.txt) · [Batch 02](../README.md)

Train a neural network on seven physical measurements and test a new apple.

## 🗺️ Visual Architecture & Workflow
![Workflow Pipeline Diagram](images/pipeline_diagram.png)


## 📋 Overview
| Detail | Info |
|--------|------|
| **Self-Paced Content** | Neural Network Fundamentals |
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


[Previous sprint](../sprint-06-unsupervised-ensemble/README.md) · [Next sprint](../sprint-08-deep-learning/README.md)
