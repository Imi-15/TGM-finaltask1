// SPDX-License-Identifier: MIT
pragma solidity >= 0.7.0 < 0.9.0;

contract StudentRegistry {
    struct Student {
        string name;
        uint256 age;
    }

    mapping(address => Student) public students;
    event StudentRegistered(address indexed studentAddress, string name, uint256 age);

    function register(string memory _name, uint256 _age) public {
        require(_age >= 18, "Age must be 18 or older");
        students[msg.sender] = Student(_name, _age);
        emit StudentRegistered(msg.sender, _name, _age);
    }

    function getStudentDetails(address _studentAddress) public view returns (string memory, uint256) {
        Student memory student = students[_studentAddress];
        return (student.name, student.age);
    }
}