import Algorithms
import Foundation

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
        let buttons = parseButtons()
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
        let buttons = parseButtons()
        let semaphore = DispatchSemaphore(value: 0)
        final class ResultBox: @unchecked Sendable {
            var cache = Set<Int>()
        }
        
        let box = ResultBox()
            
        let thread = Thread {
            var localCache = Set<Int>()
            self.pressButtons(input: 0, buttons: buttons, cache: &localCache)
            box.cache = localCache
            semaphore.signal()
        }
        
        thread.stackSize = 3 * 1024 * 1024
        thread.start()
        
        semaphore.wait()
        
        var sum = 0
        for result in box.cache {
            sum += result
        }
        return sum
    }
    
    private func pressButtons(input: Int, buttons: [Button], cache: inout Set<Int>) {
        if cache.contains(input) {
            return
        }
        var results = Set<Int>()
        for button in buttons {
            let result = press(button: button, input)
            if result < 10000 {
                results.insert(result)
            }
        }
        cache.insert(input)
        for result in results {
            pressButtons(input: result, buttons: buttons, cache: &cache)
        }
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
    
    private func parseButtons() -> [Button] {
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
        return buttons
    }
}

extension String {
    subscript(i: Int) -> Character {
        self[index(startIndex, offsetBy: i)]
    }
}
