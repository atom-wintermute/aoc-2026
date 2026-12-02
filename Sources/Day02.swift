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
        let waipoints = Array(program)
        let rs = waipoints.count(where: { $0 == "r" })
        let os = waipoints.count(where: { $0 == "o" })
        let ys = waipoints.count(where: { $0 == "y" })
        let gs = waipoints.count(where: { $0 == "g" })
        let bs = waipoints.count(where: { $0 == "b" })
        let vs = waipoints.count(where: { $0 == "v" })
        
        var position = 0
        position += rs * 6
        if vs > 0 {
            position += 5 + (vs - 1) * 6
        }
        if bs > 0 {
            position += 5 + (bs - 1) * 6
        }
        if gs > 0 {
            position += 5 + (gs - 1) * 6
        }
        if ys > 0 {
            position += 5 + (ys - 1) * 6
        }
        if os > 0 {
            position += 5 + (os - 1) * 6
        }
        
        return position - 1
    }
}
