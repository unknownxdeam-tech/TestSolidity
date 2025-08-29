// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13; //Comments are with //simbol

//EVM Ethereum Virtual Machine
//Avalanche, Fantom, Polygon

contract SimpleStorage {
    //boolean, uint, int, address, bytes are the types
    // bool hasFavoriteNumber = true;
    // string favoriteNumberInText = "Five";
    // int256 favoriteInt = -5;
    // address myAddress = 0x228be930eEacdc5284E8704ffcf20b8A0155a2f8;
    // bytes32 favoriteBytes = "cat"; // 0x131321y3jdhakj 
    uint256 public favoriteNumber; // if u dont inizialice a variable it'll be 0 zero

    struct People {
        uint256 favoriteNumber;
        string name;
    }

    People[] public people;

    function store(uint256 _favoriteNumber) public {
        favoriteNumber= _favoriteNumber;
    }

    //view, pure
    function retrieve() public view returns (uint256) {
        return favoriteNumber;
    }

    mapping(string => uint256) public nameToFavoriteNumber;

    //calldata, memory, storage
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        people.push(People(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }

}

// 0xd9145CCE52D386f254917e481eB44e9943F39138 contract address