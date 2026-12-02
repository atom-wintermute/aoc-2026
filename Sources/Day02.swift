import Algorithms

struct Day02: AdventDay {
    var data: String
    
    var program: [Character] {
        return Array(data)
    }
    
    let pattern = "roygbv"
    
    func part1() -> Any {
        let waipoints = Array(program)
        
        var position = 1
        for waipoint in waipoints {
            let path = Array(Array(pattern)[(position % 6)...] + Array(pattern))
            if let found = path.firstIndex(of: waipoint) {
                position += found + 1
            } else {
                break
            }
        }
        
        return position - 1
    }
    
    func part2() -> Any {
        false
    }
}
