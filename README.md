# VoteAnalyzer Smart Contract

The **VoteAnalyzer** contract demonstrates basic on-chain data analysis in Solidity — calculating the **mean** and **volatility (mean absolute deviation)** of a fixed dataset of votes.  

It’s a simple but clear example of how you can perform numeric analytics fully on-chain, without importing external libraries or depending on off-chain data.

---

## 📘 Overview

This contract:
- Stores a small array of numeric votes (`uint8` values).
- Computes:
  - **Mean** — the average of all votes.
  - **Volatility** — the mean absolute deviation, showing how much votes vary around the mean.
- Returns both values in a single view function.
- Contains **no imports**, **no external dependencies**, and is **fully self-contained**.

---

## 🧩 Contract Structure

| Function | Visibility | Description |
|-----------|-------------|--------------|
| `constructor()` | public | Initializes contract and seeds it with example votes. |
| `getStats()` | external view | Returns the mean and volatility as `int256` values. |
| `getVotes()` | external view | Returns all stored votes as an array. |

---

## ⚙️ Example Output

Given the hardcoded votes `[5, 7, 8, 9, 6, 8, 10, 7]`:

- **Mean** ≈ 7  
- **Volatility** ≈ 1.25  

These numbers will vary if you change the dataset.

---

## 🧠 Math Explanation

- **Mean:**  
  \[
  mean = \frac{\text{sum of all votes}}{\text{number of votes}}
  \]

- **Volatility (Mean Absolute Deviation):**  
  \[
  volatility = \frac{\sum{|vote - mean|}}{\text{number of votes}}
  \]

Both are computed using integer arithmetic. No floating-point numbers are used (Solidity doesn’t support them), so all results are integer-rounded.

---

## 🔐 Key Design Choices

- **Type Safety:** Avoids invalid casts by converting smaller unsigned types (`uint8`) into larger unsigned (`uint256`) before any `int256` conversions.
- **No Inputs:** All data is internal; the contract doesn’t require user input.
- **No External Calls:** 100% deterministic, no imports or libraries.

---

## 🚀 Deployment

1. Open [Remix IDE](https://remix.ethereum.org/)
2. Create a new file called `vote.sol`
3. Paste the contract code
4. Select compiler version `0.8.0` or above
5. Compile and deploy on a test network (e.g., Remix VM)

---

## 🧾 License

This project is licensed under the **MIT License**.

---

## ✍️ Author

**Manak Aneja**  
_Example Solidity + Data Analytics project_  
