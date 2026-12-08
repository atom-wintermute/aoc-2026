import Algorithms
import Foundation

struct Day08: AdventDay {
    var data: String
    
    var lines: [String] {
        data.split(separator: "\n").compactMap {
            String($0)
        }
    }
    
    
    func part1() -> Any {
        let seed = lines[0].split(separator: "eed: ")[1]
        let start = Int(lines[1].split(separator: "start: ")[1])!
        let length = Int(lines[2].split(separator: "length: ")[1])!
        
        var source = seed
        var step = 1
        while source.count < start + length {
            let start = source.index(source.startIndex, offsetBy: step - 1)
            let end = source.index(source.startIndex, offsetBy: step - 1 + step)
            let range = start..<end
            
            let substring = source[range]
            source += substring.reversed()
            
            step += 1
        }
        
        let startPassword = source.index(source.startIndex, offsetBy: start - 1)
        let endPassword = source.index(source.startIndex, offsetBy: start + length - 1)
        let range = startPassword..<endPassword
        
        return source[range]
    }
    
    func part2() -> Any {
        false
    }
}
