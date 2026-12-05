import Algorithms

struct Day05: AdventDay {
    var data: String
    
    var buttonsRaw: [String] {
        data.split(separator: " ").compactMap {
            String($0)
        }
    }
    
    enum Button {
        case number(value: Int)
        case multiply(value: Int)
        case divide(value: Int)
        case move(left: Int, right: Int)
        case oct
        case bksp
    }
    
    func part1() -> Any {
        var buttons: [Button] = []
        for raw in buttonsRaw {
            switch raw.filter({ $0 != "\n" }) {
            case "[oct]":
                buttons.append(.oct)
            case "[bksp]":
                buttons.append(.bksp)
            default:
                if raw.count == 3 {
                    buttons.append(.number(value: Int(raw.dropFirst().dropLast())!))
                } else if raw.count == 6 {
                    buttons.append(.move(
                        left: raw[1].wholeNumberValue!,
                        right: raw[4].wholeNumberValue!
                    ))
                } else if raw.count == 4 {
                    if raw[1] == "*" {
                        buttons.append(.multiply(value: raw[2].wholeNumberValue!))
                    } else if raw[1] == "/" {
                        buttons.append(.divide(value: raw[2].wholeNumberValue!))
                    } else {
                        fatalError()
                    }
                } else {
                    fatalError()
                }
                break
            }
        }
        
        var results = Set<Int>()
        
        for button in buttons {
            let first = press(button: button, 0)
            results.insert(first)
            
            // second press
            for button in buttons {
                let second = press(button: button, first)
                results.insert(second)
                
                // third press
                for button in buttons {
                    let third = press(button: button, second)
                    results.insert(third)
                }
            }
        }
        
        var sum = 0
        for result in results {
            sum += result
        }
        return sum
    }
    
    func part2() -> Any {
        false
    }
    
    private func press(button: Button, _ input: Int) -> Int {
        var pressResult = 0
        switch button {
            case .number(value: let value):
            if input == 0 {
                pressResult = value
            } else {
                pressResult = input * 10 + value
            }
        case .multiply(value: let value):
            pressResult = input * value
        case .divide(value: let value):
            pressResult = input / value
        case .move(left: let left, right: let right):
            let string = String(input)
            var result = ""
            for symbol in string {
                if symbol == Character(String(left)) {
                    result += String(right)
                } else {
                    result += String(symbol)
                }
            }
            pressResult = Int(result)!
        case .oct:
            pressResult = Int(String(input, radix: 8))!
        case .bksp:
            pressResult = input / 10
        }
        
        return pressResult
    }
}

extension String {
    subscript(i: Int) -> Character {
        self[index(startIndex, offsetBy: i)]
    }
}
