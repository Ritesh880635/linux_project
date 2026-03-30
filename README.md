# The Open Source Audit — Capstone Project

**Course:** Open Source Software (OSS NGMC)
**Student:** Ritesh Kumar
**Registration Number:** 24BCE10336

---

## Project Overview

This capstone project is a comprehensive audit of open-source software, using **Python** as the primary subject. It covers Python's history, licensing philosophy, ethical dimensions, system integration on Linux, ecosystem architecture, and a technical comparison with MATLAB. The project also includes five practical Bash scripts demonstrating key Linux and OSS concepts.

---

## Table of Contents

- [Section A1 — The Story of Python](#section-a1--the-story-of-python)
- [Section A2 — The PSF License & Open-Source Freedom](#section-a2--the-psf-license--open-source-freedom)
- [Section A3 — Ethics of Open Source](#section-a3--ethics-of-open-source)
- [Section B — Python on Linux](#section-b--python-on-linux)
- [Section C — Python's Ecosystem](#section-c--pythons-ecosystem)
- [Section D — Python vs MATLAB](#section-d--python-vs-matlab)
- [Bash Scripts](#bash-scripts)

---

## Section A1 — The Story of Python

Traces the origin of Python from Guido van Rossum's 1989 Christmas holiday project at CWI, Amsterdam. Covers:

- The frustrations with the ABC language that motivated Python's design
- Python's core philosophy: trusting the programmer, readability, and flexibility
- The role of CWI's open research environment in Python's early growth
- The "Benevolent Dictator For Life" (BDFL) governance model and its evolution into a Steering Council in 2018

---

## Section A2 — The PSF License & Open-Source Freedom

A critical analysis of the Python Software Foundation (PSF) License and its implications. Topics include:

- What the PSF License permits: free commercial use with minimal conditions
- Comparison with the GNU General Public License (GPL) and copyleft requirements
- Analysis through Richard Stallman's Four Freedoms framework
- The strategic tradeoff: broad industry adoption vs. lack of mandatory contribution

---

## Section A3 — Ethics of Open Source

An argument-driven ethical analysis focusing on collaboration, exploitation, and invisible labor. Covers:

- How open source acts as a "force multiplier" for companies like Instagram and Meta
- The invisible labor problem: unpaid maintainers of critical libraries (e.g., NumPy, Requests)
- Proposed solutions: PSF grants, GitHub Sponsors, and direct corporate funding
- The argument that the problem is not the license itself, but how the ecosystem is sustained

---

## Section B — Python on Linux

A technical analysis of Python's integration into Linux systems. Topics include:

- Python as a system dependency on Ubuntu, Fedora, and similar distros
- Directory structure: `/usr/lib/python3.x/` (package manager) vs `/usr/local/lib/python3.x/` (user-installed)
- The Python 2 vs Python 3 transition and its historical impact
- Virtual environments and the `pip` ecosystem, including package safety considerations

---

## Section C — Python's Ecosystem

An ecosystem analysis covering interpreters, dependencies, and architecture. Topics include:

- Python interpreter variants: CPython, PyPy, MicroPython, Jython
- The scientific stack: NumPy, Pandas, Matplotlib, Scikit-learn, Jupyter
- Evolution from LAMP to the LLMP stack (Linux, Nginx, MySQL/PostgreSQL, Python)
- Python Software Foundation governance and the PEP (Python Enhancement Proposal) system

---

## Section D — Python vs MATLAB

A structured technical comparison across key dimensions:

| Dimension | Python | MATLAB |
|---|---|---|
| Cost | Free (open source) | Hundreds–thousands/year |
| Security | Fully auditable source | Opaque/proprietary |
| Support | Community-driven | Professional/contractual |
| Modify & Redistribute | Fully permitted | Prohibited by EULA |
| Governance | PSF + Steering Council | MathWorks (corporate) |

**Verdict:** Python is preferred for data science, ML, and general-purpose deployment. MATLAB is preferred for safety-critical engineering (aerospace, medical, automotive) with certified toolboxes.

---

## Bash Scripts

Five Bash scripts demonstrating practical Linux and OSS concepts.

### Script 1 — System Identity Report
**File:** `welcome_screen.sh`
Displays OS distribution, kernel version, logged-in user, home directory, uptime, and date/time. Demonstrates variables and command substitution.

```bash
bash welcome_screen.sh
```

### Script 2 — FOSS Package Inspector
**File:** `foss_inspector.sh`
Checks whether a specified FOSS package is installed (supports both `dpkg`/Debian and `rpm`/Red Hat systems), retrieves its version, and describes its purpose using a `case` statement.

```bash
bash foss_inspector.sh
```

### Script 3 — Disk and Permission Auditor
**File:** `disk_auditor.sh`
Iterates over key system directories (`/etc`, `/var`, `/usr`, `/tmp`, `/home`, `/bin`) and reports disk usage, owner, and permissions for each using `du`, `ls`, and `awk`.

```bash
bash disk_auditor.sh
```

### Script 4 — Log File Analyzer
**File:** `log_analyzer.sh`
Accepts a log file path as a command-line argument, reads it line by line, and counts occurrences of `ERROR` and `WARNING` keywords. Outputs a formatted summary.

```bash
bash log_analyzer.sh /var/log/syslog
```

### Script 5 — Open Source Manifesto Generator
**File:** `manifesto_generator.sh`
Interactively prompts the user for their name, a favourite FOSS tool, and their reason for supporting open source. Composes a personalized manifesto paragraph and saves it to a `.txt` file.

```bash
bash manifesto_generator.sh
```

---

## Key Concepts Covered

- Open-source licensing (PSF, GPL, permissive vs. copyleft)
- Python history and governance models
- Linux system architecture and Python integration
- Virtual environments and the pip ecosystem
- Ethical dimensions of open-source sustainability
- Comparative analysis of open-source vs. proprietary software
- Bash scripting: variables, loops, conditionals, command substitution, file I/O

---

## License

This project is submitted as academic coursework for the OSS NGMC course. All Bash scripts are original work by Ritesh Kumar (24BCE10336).
