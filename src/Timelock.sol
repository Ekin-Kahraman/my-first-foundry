// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract TimeLock {
    uint256 public unlockTime;
    address public beneficiary;

    constructor(uint256 _unlockTime, address _beneficiary) {
        unlockTime = _unlockTime;
        beneficiary = _beneficiary;
    }

    function withdraw() public {
        require(block.timestamp >= unlockTime, "Locked");
        require(msg.sender == beneficiary, "Not beneficiary");
        (bool ok,) = payable(beneficiary).call{value: address(this).balance}("");
        require(ok, "Transfer failed");
    }

    receive() external payable {}
}
