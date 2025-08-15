// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {FHE, euint64, externalEuint64} from "@fhevm/solidity/lib/FHE.sol";
import {SepoliaConfig} from "@fhevm/solidity/config/ZamaConfig.sol";

contract EncryptedTaxCalculator is SepoliaConfig {
    euint64 private _lastTax;

    function calculateTax(externalEuint64 incomeEnc, bytes calldata proof)
        external
        returns (euint64)
    {
        euint64 income = FHE.fromExternal(incomeEnc, proof);

        // Только умножение на 13
        _lastTax = FHE.mul(income, FHE.asEuint64(13));

        FHE.allowThis(_lastTax);
        FHE.allow(_lastTax, msg.sender);

        return _lastTax;
    }

    function getLastTax() external view returns (euint64) {
        return _lastTax;
    }
}
