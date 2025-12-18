pragma solidity ^0.8.18;

contract HelloWorld {
    string public yourName;

    constructor() {
        yourName = "ASMA AMLAL";
    }

    function setName(string memory nm) public {
        yourName = nm;
    }
}
