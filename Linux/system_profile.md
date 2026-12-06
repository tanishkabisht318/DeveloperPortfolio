# System Profile

> Replace every bracketed item with information collected from your own Ubuntu/WSL terminal. Do not guess hardware values.

| Component | Specification |
|---|---|
| CPU model and number of cores | [Run `lscpu`; record Model name and CPU(s)] |
| Total RAM | [Run `free -h`; record total] |
| Available RAM | [Run `free -h`; record available] |
| Primary storage size and type (SSD/HDD) | [Run `lsblk -o NAME,SIZE,TYPE,ROTA,MODEL`; record the relevant disk. If type is unclear, say Not reported.] |
| Operating system | [Run `cat /etc/os-release`] |
| Kernel version | [Run `uname -r`] |

## Binary Number Representation

### Decimal 75 to binary (division by 2)

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75₁₀ = 1001011₂**.

### Binary 110101 to decimal (positional weights)

`110101₂ = (1×2⁵) + (1×2⁴) + (0×2³) + (1×2²) + (0×2¹) + (1×2⁰)`

`= 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀`

### Why computers use binary

Computers use binary because digital electronic circuits can reliably represent and process two states, commonly interpreted as 0 and 1.
# Linux System Profile

## System Information

- Processor: Intel(R) Core(TM) 3 100U
- CPU Cores: 4
- Logical CPUs: 8
- Threads per Core: 2
- Architecture: x86_64
- Operating System: Ubuntu 26.04.1 LTS
- Environment: Windows Subsystem for Linux 2 (WSL2)
- Kernel: 6.18.58.1-microsoft-standard-WSL2

## Memory Information

- Total RAM: 5.6 GiB
- Available RAM: 5.2 GiB
- Swap Memory: 2.0 GiB

## CPU Configuration

The system uses an Intel Core 3 100U processor
with 4 physical cores and 8 logical CPUs.
It supports 2 threads per core.

## Conclusion

This report summarizes the CPU, memory,
operating system, and architecture details
of the Linux environment.
nano Linux/number_conversions.md
# Number System Conversions

## 1. Decimal to Binary

Decimal number: 75

75 ÷ 2 = 37 remainder 1
37 ÷ 2 = 18 remainder 1
18 ÷ 2 = 9 remainder 0
9 ÷ 2 = 4 remainder 1
4 ÷ 2 = 2 remainder 0
2 ÷ 2 = 1 remainder 0
1 ÷ 2 = 0 remainder 1

Reading remainders from bottom to top:

75 (Decimal) = 1001011 (Binary)

## 2. Binary to Decimal

Binary number: 110101

= 1×2⁵ + 1×2⁴ + 0×2³ + 1×2² + 0×2¹ + 1×2⁰

= 32 + 16 + 0 + 4 + 0 + 1

= 53

110101 (Binary) = 53 (Decimal)
