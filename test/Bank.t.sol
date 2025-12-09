// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "forge-std/console.sol";
import "../src/Bank.sol";

contract BankTest is Test { 
    Bank public bank;
    address public alice;
    address public bob;
    address public charlie;
    address public david;
    address public eve;

    function setUp() public {
        bank = new Bank();
        alice = makeAddr("alice");
        bob = makeAddr("bob");
        charlie = makeAddr("charlie");
        david = makeAddr("david");
        eve = makeAddr("eve");

        vm.deal(alice, 1000 ether);
        vm.deal(bob, 1000 ether);
        vm.deal(charlie, 1000 ether);
        vm.deal(david, 1000 ether);
        vm.deal(eve, 1000 ether);
    }

    function test_deposit() public {
        assertEq(bank.getBalance(alice), 0 ether);
        vm.startPrank(alice);
        bank.deposit{value: 10 ether}();
        vm.stopPrank();
        assertEq(bank.getBalance(alice), 10 ether);

        // 对于数组类型的public 属性，solidity生成的getter方法签名是：
        // function top3(uint256 index) external view returns (address, uint256)
        // 该数组的元素是一个 struct结构体，getter方法会将结构体的成员分别返回，
        // 即返回一个元组。
        (address user, uint256 amount) = bank.top3(0);
        assertEq(user, alice);
        assertEq(amount, 10 ether);

    }

    function test_top3() public {
        vm.startPrank(alice);
        bank.deposit{value: 10 ether}();
        vm.stopPrank();
        vm.startPrank(bob);
        bank.deposit{value: 20 ether}();
        vm.stopPrank();

        // 检查有两个用户存入时，top3情况
        (address user, uint256 amount) = bank.top3(0);
        assertEq(user, bob);
        assertEq(amount, 20 ether);
        (user, amount) = bank.top3(1);
        assertEq(user, alice);
        assertEq(amount, 10 ether);
        (user, amount) = bank.top3(2);
        assertEq(user, address(0));
        assertEq(amount, 0 ether);

        vm.startPrank(charlie);
        bank.deposit{value: 30 ether}();
        vm.stopPrank();

        // 检查有三个用户存入时，top3情况
        (user, amount) = bank.top3(0);
        assertEq(user, charlie);
        assertEq(amount, 30 ether);
        (user, amount) = bank.top3(1);
        assertEq(user, bob);
        assertEq(amount, 20 ether);
        (user, amount) = bank.top3(2);
        assertEq(user, alice);
        assertEq(amount, 10 ether);

        vm.startPrank(david);
        bank.deposit{value: 40 ether}();
        vm.stopPrank();

        // 检查有四个用户存入时，top3情况
        (user, amount) = bank.top3(0);
        assertEq(user, david);
        assertEq(amount, 40 ether);
        (user, amount) = bank.top3(1);
        assertEq(user, charlie);
        assertEq(amount, 30 ether);
        (user, amount) = bank.top3(2);
        assertEq(user, bob);

        vm.startPrank(eve);
        bank.deposit{value: 50 ether}();

        // 检查有五个用户存入时，top3情况
        (user, amount) = bank.top3(0);
        assertEq(user, eve);
        assertEq(amount, 50 ether);
        (user, amount) = bank.top3(1);
        assertEq(user, david);
        assertEq(amount, 40 ether);
        (user, amount) = bank.top3(2);
        assertEq(user, charlie);
        assertEq(amount, 30 ether);

        // 测试一个用户多次存入后的top3情况
        vm.startPrank(alice);
        bank.deposit{value: 30 ether}();
        vm.stopPrank();

        (user, amount) = bank.top3(0);
        assertEq(user, eve);
        assertEq(amount, 50 ether);
        (user, amount) = bank.top3(1);
        assertEq(user, david);
        assertEq(amount, 40 ether);
        (user, amount) = bank.top3(2);
        assertEq(user, alice);
        assertEq(amount, 40 ether);

        vm.startPrank(alice);
        bank.deposit{value: 20 ether}();
        vm.stopPrank();
        (user, amount) = bank.top3(0);
        assertEq(user, alice);
        assertEq(amount, 60 ether);
        (user, amount) = bank.top3(1);
        assertEq(user, eve);
        assertEq(amount, 50 ether);
        (user, amount) = bank.top3(2);
        assertEq(user, david);
        assertEq(amount, 40 ether);        
    }

    function test_withdraw_failure() public { 
        vm.startPrank(alice);
        bank.deposit{value: 10 ether}();

        vm.expectRevert("Only admin can call this function");
        bank.withdraw();
        vm.stopPrank();
    }

    function test_withdraw_success() public {
        vm.startPrank(alice);
        bank.deposit{value: 10 ether}();
        vm.stopPrank();

        vm.startPrank(bob);
        bank.deposit{value: 20 ether}();
        vm.stopPrank();

        vm.expectEmit(true, false, false, false);
        emit Bank.AdminWithdrawSuccess(30 ether);
        bank.withdraw();

        assertEq(bank.getBalance(alice), 0 ether);
        assertEq(bank.getBalance(bob), 0 ether);

    }

    // 添加 支持 payable 的 receive() 函数，
    // 以便 test_withdraw_success() 测试用例能测试成功
    receive() external payable {
    }
}