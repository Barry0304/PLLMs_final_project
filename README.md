# PLLMs Final Project

This project explores how different lightweight fine-tuning strategies—specifically LoRA, QLoRA, and prompt engineering—can improve the performance of a small LLM, **Qwen3-0.6B**, on reasoning and language tasks.

## Project Overview

I selected **Alpaca** and **GSM8K** as training datasets to examine how domain-specific fine-tuning influences downstream evaluation. To measure performance fairly, I used **LiveBench**, a contamination-free benchmark that provides standardized testing across multiple task categories.

The entire workflow involved building a complete training and inference pipeline, running the model through vLLM, and evaluating each variant with consistent prompts. Overall, the project aims to understand what practical gains (or losses) arise when adapting a compact model using modern PEFT techniques.

## Environment

The project relies on the following key libraries:
- `torch`
- `transformers`
- `datasets`
- `peft`
- `bitsandbytes`
- `trl`
- `vllm` (for efficient inference server)

## Data

- **Alpaca**: Used for instruction tuning to improve general instruction following.
- **GSM8K**: Used to improve reasoning capabilities, specifically in mathematics.

## Evaluation: LiveBench

To evaluate the models objectively and avoid test set contamination, this project uses [LiveBench](https://github.com/LiveBench/LiveBench).

LiveBench is designed to limit potential contamination by releasing new questions monthly and having verifiable, objective ground-truth answers. For this project, we specifically focus on the following LiveBench categories:
- **Language**: Connections, typos, etc.
- **Math**: Various mathematical reasoning tasks (AMPS, Olympiad, etc.).

### LiveBench Citation

If you use LiveBench, please cite the original repository and paper:

**Repository:** [https://github.com/LiveBench/LiveBench](https://github.com/LiveBench/LiveBench)

```bibtex
@inproceedings{livebench,
  title={LiveBench: A Challenging, Contamination-Free {LLM} Benchmark},
  author={Colin White and Samuel Dooley and Manley Roberts and Arka Pal and Benjamin Feuer and Siddhartha Jain and Ravid Shwartz-Ziv and Neel Jain and Khalid Saifullah and Sreemanti Dey and Shubh-Agrawal and Sandeep Singh Sandha and Siddartha Venkat Naidu and Chinmay Hegde and Yann LeCun and Tom Goldstein and Willie Neiswanger and Micah Goldblum},
  booktitle={The Thirteenth International Conference on Learning Representations},
  year={2025},
}
```

## Running the Project

The main workflow is documented in `project.ipynb`. It includes:
1.  **Loading Data**: Loading and analyzing Alpaca and GSM8K.
2.  **Training**: Fine-tuning Qwen3-0.6B using LoRA/QLoRA.
3.  **Inference**: Running the model via vLLM.
4.  **Evaluation**: Using scripts like `run_livebench.py` to evaluate the model on LiveBench tasks.
