# Linux System Profile

System information was collected from my Kali Linux virtual machine using
`lscpu`, `free -h`, `lsblk`, and `uname -a`.

| Component | Specification |
|---|---|
| CPU | AMD Ryzen 5 6600H with Radeon Graphics; 4 CPUs exposed to the VM |
| Memory | 5.0 GiB total; 3.0 GiB available when checked |
| Primary storage | 23.2 GB VBOX virtual hard disk (`sda`); guest reports `ROTA=1` |
| Operating system | Kali GNU/Linux Rolling |
| Kernel | 7.1.5+kali-amd64 |

## Manual binary conversion

### Convert decimal 75 to binary

Repeatedly divide by 2 and record each remainder:

- 75 ÷ 2 = 37 remainder **1**
- 37 ÷ 2 = 18 remainder **1**
- 18 ÷ 2 = 9 remainder **0**
- 9 ÷ 2 = 4 remainder **1**
- 4 ÷ 2 = 2 remainder **0**
- 2 ÷ 2 = 1 remainder **0**
- 1 ÷ 2 = 0 remainder **1**

Read the remainders from bottom to top: **75₁₀ = 1001011₂**.

### Convert binary 1001011 to decimal

Apply the positional weights from right to left:

`1×2⁶ + 0×2⁵ + 0×2⁴ + 1×2³ + 0×2² + 1×2¹ + 1×2⁰`

`= 64 + 0 + 0 + 8 + 0 + 2 + 1 = 75`

Therefore, **1001011₂ = 75₁₀**.

### Why computers use binary

Computer circuits can reliably represent two states, such as low and high voltage. Binary uses 0 and 1 to represent those states, so computers can store and process information with these circuits.
