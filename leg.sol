// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BasicContract {
    // State variables
    address public owner;
    uint256 public value;
    string public message;
    
    // Events
    event ValueSet(uint256 newValue);
    event MessageSet(string newMessage);
    
    // Constructor
    constructor() {
        owner = msg.sender;
        message = "Hello, World!";
    }
    
    // Modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }
    
    // Functions
    function setValue(uint256 _newValue) public onlyOwner {
        value = _newValue;
        emit ValueSet(_newValue);
    }
    
    function setMessage(string memory _newMessage) public onlyOwner {
        message = _newMessage;
        emit MessageSet(_newMessage);
    }
    
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    // Function to receive ETH
    receive() external payable {}
}
