import { DeployFunction } from "hardhat-deploy/types";
import { HardhatRuntimeEnvironment } from "hardhat/types";

const func: DeployFunction = async function (hre: HardhatRuntimeEnvironment) {
  const { deployer } = await hre.getNamedAccounts();
  const { deploy } = hre.deployments;

  const deployedTax = await deploy("EncryptedTaxCalculator", {
    from: deployer,
    log: true,
  });

  console.log(`✅ EncryptedTaxCalculator deployed at:`, deployedTax.address);
};

export default func;
func.id = "deploy_encryptedTaxCalculator";
func.tags = ["EncryptedTaxCalculator"];
