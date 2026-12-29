contract Vuln {
    mapping(address=>uint) balances;
    function withdraw(uint amount) public {
        require(amount >= balances[msg.sender]);
        msg.sender.transfer(amount);
        balances[msg.sender] -= amount;
    }
}
