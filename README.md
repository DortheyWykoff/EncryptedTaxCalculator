Private Tax Calculator (Zama FHEVM + Sepolia)

A Fully Homomorphic Encryption (FHE) demo project built on top of Zama's FHEVM, deployed on Ethereum Sepolia testnet.
This DApp allows a user to privately calculate their income tax (13%) without revealing the actual income value to the blockchain.

✨ Features

Privacy-Preserving Computation – Your income remains encrypted end-to-end.

Zama FHEVM Integration – Uses Zama's official SDK for encryption, proof generation, and user-side decryption.

Sepolia Testnet – Runs on Ethereum's Sepolia testnet.

MetaMask Wallet Support – Connect and sign transactions directly from your browser.

Relayer Integration – Offloads encryption/decryption tasks via Zama Relayer.

Modern UI – Includes animated visual effects for better user experience.

🛠️ Technologies Used

Solidity – Smart contract for tax calculation.

Zama FHEVM SDK – FHE operations and Relayer connection.

ethers.js v6 – Ethereum interaction from frontend.

Hardhat – Development, compilation, and deployment.

SepoliaConfig – Zama KMS address configuration for Sepolia.

MetaMask – Wallet connection and signing.

📂 Project Structure
contracts/               # Solidity contracts
  EncryptedTaxCalculator.sol
frontend/                # index.html, CSS, JS frontend
scripts/                 # Deployment scripts (Hardhat)
.env                     # Environment variables
hardhat.config.ts        # Hardhat configuration

🚀 Installation & Setup
1️⃣ Clone the repository
git clone https://github.com/your-username/private-tax-calculator.git
cd private-tax-calculator

2️⃣ Install dependencies
npm install

3️⃣ Configure environment variables

Create a .env file:

MNEMONIC=your_wallet_mnemonic
PRIVATE_KEY=your_wallet_private_key
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/YOUR_INFURA_KEY
INFURA_API_KEY=YOUR_INFURA_KEY
KMS_ADDRESS=0x1364cBBf2cDF5032C47d8226a6f6FBD2AFCDacAC
RELAYER_URI=https://relayer.testnet.zama.cloud
PORT=3001

4️⃣ Compile the smart contract
npx hardhat compile

5️⃣ Deploy to Sepolia
npx hardhat deploy --network sepolia

6️⃣ Run the frontend

Simply open frontend/index.html in your browser, or serve locally:

npx serve frontend

💻 How It Works

User enters income in the UI.

Relayer SDK encrypts the value and generates a ZK proof.

Smart Contract receives the encrypted input and computes (income * 13) / 100 homomorphically.

Result is stored encrypted on-chain.

User decrypts the result locally using their private key.

🔗 Smart Contract Example
euint64 income = FHE.fromExternal(incomeEnc, proof);
euint64 percent = FHE.mul(income, FHE.asEuint64(13));
_lastTax = FHE.div(percent, FHE.asEuint64(100));
FHE.allowThis(_lastTax);
FHE.allow(_lastTax, msg.sender);

📜 License

MIT License – Feel free to use and modify for your own projects.