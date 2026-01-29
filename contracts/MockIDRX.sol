// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol"; // Fitur Tanda Tangan (Gasless)
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol"; // Fitur Burn (Bakar Token)

contract IDRX is ERC20, ERC20Permit, ERC20Burnable {
    
    constructor() 
        ERC20("Rupiah Token", "IDRX") 
        ERC20Permit("Rupiah Token") // Inisialisasi Permit
    {
        // Mint 1 Juta Token ke deployer saat start
        _mint(msg.sender, 1000000 * 10**18);
    }

    // Fungsi Faucet (Hanya untuk testing, hapus kalau mau production!)
    function mint(address to, uint256 amount) public {
        _mint(to, amount);
    }
    
    // override decimals agar presisi (biasanya IDRT asli 2 atau 6, tapi default EVM 18)
    function decimals() public view virtual override returns (uint8) {
        return 18; 
    }
}