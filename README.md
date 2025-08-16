# Ethstorage V1 Trusted Setup Ceremony

Detailed guide to contribute to the ceremony which is essential for our Groth16 & SNARK circuits which are integral to EthStorage’s proof-of-storage guarantees.

![EthStorage Ceremony](./docs/banner.png)

**Ceremony Period:** Aug 13–22, 2025 (UTC)

EthStorage is the Layer 2 Data Availability solution decentralized and built on Ethereum. With zk-SNARK circuits we ensure trustless proof of storage, enabling decentralized storage for rollups. This ceremony will allow individuals to contribute randomness, ensuring circuit security.

---

## Requirements

### Operating System
- Linux (recommended Ubuntu 20.04 or above)
- macOS
- Windows (via WSL2)

### System
- 4GB RAM (minimum)
- 2 vCPUs (minimum)
- 10GB disk space (minimum)
- Stable internet connection

### GitHub Account
You will need a GitHub account to contribute. Recommended:
- Non-throwaway account (established)
- Two-factor authentication enabled
- Fork this repository: `https://github.com/zkLuckyX/ethstorage-trusted-setup-ceremony`

---

## Install Dependencies

1. **System packages**
```bash
sudo apt update && sudo apt upgrade -y
sudo apt install git curl build-essential screen jq pkg-config libssl-dev make -y
```

2. **Install NVM (Node Version Manager)**
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
source ~/.bashrc
```

3. **Install Node.js (18 LTS recommended)**
```bash
nvm install 18
nvm use 18
node -v
npm -v
```

4. **Install ceremony CLI (phase2cli example)**
```bash
npm install -g phase2cli
```

---

## Install Ceremony (local copy)

### Step 1: Create a directory for the ceremony
```bash
mkdir -p ~/ethstorage-trusted-setup-ceremony
cd ~/ethstorage-trusted-setup-ceremony
```

### Step 2: Clone this repository
```bash
git clone https://github.com/zkLuckyX/ethstorage-trusted-setup-ceremony.git
cd ethstorage-trusted-setup-ceremony
```

### Step 3: Install CLI (if this repo provides one)
```bash
npm install -g .
# or for testing locally:
# npm link
```

### Step 4: Authenticate with GitHub (PAT or device flow)
```bash
# Example: show auth instructions
echo "Generate a Personal Access Token with 'repo' scope or use 'phase2cli auth' if using phase2cli."
```

---

## Contribute Ceremony

Open a screen session so the process runs in background:
```bash
screen -S ceremony
```

Run the contribution command (example):
```bash
phase2cli contribute --circuit ethstorage-v1-trusted-setup-ceremony
```

Detach from screen: `Ctrl+A D`  — reattach: `screen -r ceremony`

---

## Screen commands
- List sessions: `screen -ls`
- Attach: `screen -r ceremony`
- Detach: `Ctrl+A D`
- Kill: `screen -X -S ceremony quit`

---

## Cleanup & Logout
After completing your contribution, revoke tokens and remove local files if desired:
```bash
rm -rf ~/ethstorage-trusted-setup-ceremony
phase2cli logout || true
```

---

## FAQ

**Q:** My contribution timed out or I was removed from queue. What now?  
**A:** Rejoin the process; the queue is parallel and slots are managed by the ceremony coordinator. Re-run the contribute command when ready.

**Q:** How long does a contribution take?  
**A:** Typically minutes to tens of minutes depending on queue and compute resources.

---

## Included files
- README.md
- install.sh (helper)
- package.json (CLI package stub)
- cli/index.js (optional helper CLI)
- docs/banner.png (banner image shown above)

