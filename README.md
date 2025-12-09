# 题目 使用 Foundry 测试 Bank 合约

## 为Bank合约编写测试
### 测试Case包括

1. 断言检查存款前后用户在 Bank 合约中的存款额更新是否正确。
2. 检查存款金额的前 3 名用户是否正确，分别检查有1个、2个、3个、4 个用户， 以及同一个用户多次存款的情况。
3. 检查只有管理员可取款，其他人不可以取款。

请提交 github 仓库，仓库中需包含运行 case 通过的日志。

## 该题已完成
测试代码在 test/Bank.t.sol
1. test case：test_deposit()
2. test case：test_top3()
3. test case：test_withdraw_failure() 和 test_withdraw_success()

## 所有测试用例已通过
以下是测试日志：
```shell
# 运行全部测试用例
forge test 
[⠊] Compiling...
No files changed, compilation skipped

Ran 4 tests for test/Bank.t.sol:BankTest
[PASS] test_deposit() (gas: 172508)
[PASS] test_top3() (gas: 648944)
[PASS] test_withdraw_failure() (gas: 172995)
[PASS] test_withdraw_success() (gas: 255519)
Suite result: ok. 4 passed; 0 failed; 0 skipped; finished in 2.58ms (2.14ms CPU time)

Ran 1 test suite in 6.46ms (2.58ms CPU time): 4 tests passed, 0 failed, 0 skipped (4 total tests)
```
```shell
# 运行 test_deposit() 用例
forge test --match-test deposit
[⠊] Compiling...
No files changed, compilation skipped

Ran 1 test for test/Bank.t.sol:BankTest
[PASS] test_deposit() (gas: 172508)
Suite result: ok. 1 passed; 0 failed; 0 skipped; finished in 1.38ms (140.39µs CPU time)

Ran 1 test suite in 6.91ms (1.38ms CPU time): 1 tests passed, 0 failed, 0 skipped (1 total tests)
```
```shell
# 运行 test_top3() 用例
forge test --match-test top3
[⠊] Compiling...
No files changed, compilation skipped

Ran 1 test for test/Bank.t.sol:BankTest
[PASS] test_top3() (gas: 648944)
Suite result: ok. 1 passed; 0 failed; 0 skipped; finished in 2.32ms (482.04µs CPU time)

Ran 1 test suite in 7.77ms (2.32ms CPU time): 1 tests passed, 0 failed, 0 skipped (1 total tests)
```
```shell
# 运行 test_withdraw_failure() 和 test_withdraw_success() 用例
forge test --match-test withdraw
[⠊] Compiling...
No files changed, compilation skipped

Ran 2 tests for test/Bank.t.sol:BankTest
[PASS] test_withdraw_failure() (gas: 172995)
[PASS] test_withdraw_success() (gas: 255519)
Suite result: ok. 2 passed; 0 failed; 0 skipped; finished in 1.06ms (374.19µs CPU time)

Ran 1 test suite in 4.89ms (1.06ms CPU time): 2 tests passed, 0 failed, 0 skipped (2 total tests)
```