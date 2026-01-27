# Calculator Smart Contract

A decentralized calculator implemented in Solidity using Foundry as the development framework.

## 📋 Description

The `Calculator` contract is a smart contract that implements basic mathematical operations (addition, subtraction, multiplication, and division) with permission control. It allows users to execute operations and maintains a record of the last calculated result.

## 🔧 Features

- **Addition**: Adds two numbers and emits an event
- **Subtraction**: Subtracts the second number from the first and emits an event
- **Multiplication**: Multiplies two numbers and emits an event
- **Division**: Divides the first number by the second (only admin can call)
- **Access Control**: Only the admin can execute divisions using the `onlyAdmin` modifier
- **Result Storage**: Keeps track of the last calculated result
- **Event Emission**: Each operation emits an event with the parameters and result

## 📦 Project Structure

```
.
├── src/
│   └── Calculator.sol        # Main contract
├── test/
│   └── CalculatorTest.t.sol  # Test suite
├── foundry.toml              # Foundry configuration
└── README.md
```

## 🔐 State Variables

- `result`: Stores the last calculated result
- `admin`: Address of the administrator (only one who can execute divisions)

## 📝 Public Functions

### `addition(uint256 firstNumber_, uint256 secondNumber_) → uint256`
Calculates the sum of two numbers.

### `susbtration(uint256 firstNumber_, uint256 secondNumber_) → uint256`
Calculates the subtraction of two numbers.

### `multiplier(uint256 firstNumber_, uint256 secondNumber_) → uint256`
Calculates the multiplication of two numbers.

### `division(uint256 firstNumber_, uint256 secondNumber_) → uint256`
Calculates the division of two numbers. **Requires admin permissions.**

## 🏗️ Constructor

```solidity
constructor(uint256 firstResult_, address admin_)
```

- `firstResult_`: Initial result of the contract
- `admin_`: Address of the administrator

## 📢 Events

- `Addition(uint256 firstNumber, uint256 secondNumber, uint256 result)`
- `Substration(uint256 firstNumber, uint256 secondNumber, uint256 result)`
- `Multiplier(uint256 firstNumber, uint256 secondNumber, uint256 result)`
- `Division(uint256 firstNumber, uint256 secondNumber, uint256 result)`

## 🧪 Testing

The project includes a comprehensive test suite that verifies:

- Correct contract initialization
- Functionality of each mathematical operation
- Access control (admin only for division)
- Overflow handling in multiplication
- Prevention of division by zero
- Correct event emission

### Running Tests

```shell
forge test
```

### Running Tests with Verbosity

```shell
forge test -v
```

## 🔨 Development

### Build

```shell
forge build
```

### Clean

```shell
forge clean
```

### Format

```shell
forge fmt
```

## 📄 License

MIT

## 🔗 Resources

- [Foundry Documentation](https://book.getfoundry.sh/)
- [Solidity Documentation](https://docs.soliditylang.org/)
- [Ethereum Development](https://ethereum.org/developers)
