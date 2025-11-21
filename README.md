# Stockholm - Educational Ransomware Simulator

**WARNING: For educational purposes only. Never use maliciously.**

## Description
Simulates ransomware by encrypting Wannacry-targeted files in `~/infection` using Fernet (AES-128 CBC).

## Requirements
- Docker (no sudo needed on 42 campus)
- ~/infection folder with test files

## Setup
1. `mkdir -p ~/infection` - Create infection folder
2. Add test files (.txt, .pdf, .jpg, etc.)
3. `make build` - Build Docker image

## Usage
**Run container:** `make run`
**Encrypt:** `python3 stockholm.py` (enter 16+ char key)
**Decrypt:** `python3 stockholm.py -r "YourKey"`
**Silent:** `python3 stockholm.py -s`
**Help:** `python3 stockholm.py -h`
**Version:** `python3 stockholm.py -v`

## Technical Details
- Algorithm: Fernet (AES-128 CBC + HMAC)
- Key: SHA-256 derived from password
- Extension: .ft added to encrypted files
- Scope: Only Wannacry extensions in ~/infection

## Cleanup
`make clean` - Remove Docker image and containers
