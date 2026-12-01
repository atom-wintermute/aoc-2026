import Algorithms

struct Day01: AdventDay {
    var data: String
    
    var entities: [Int] {
        data.split(separator: "\n").compactMap {
            Int($0)
        }
    }
    
    func part1() -> Any {
        let numbers = calculateFrequency()
        let top = numbers.sorted { $0.value > $1.value }.prefix(3).map(\.key)
        return top.reduce(1, *)
    }
    
    func part2() -> Any {
        let numbers = calculateFrequency()
        let least = numbers.sorted { $0.value < $1.value }.prefix(3).map(\.key)
        return least.reduce(1, *)
    }
    
    // MARK: - Private
    
    private func calculateFrequency() -> [Int: Int] {
        var numbers = [Int: Int]()
        for entity in entities {
            if (numbers[entity] != nil) {
                numbers[entity]! += 1
            } else {
                numbers[entity] = 1
            }
        }
        return numbers
    }
}
