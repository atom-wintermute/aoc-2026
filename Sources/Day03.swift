import Algorithms

struct Day03: AdventDay {
    var data: String
    
    var rows: [[Character]] {
        data.split(separator: "\n").map {
            return Array($0)
        }
    }
    
    func part1() -> Any {
        var sum = 0
        
        for (y, row) in rows.enumerated() {
            if y == rows.count - 1 {
                continue
            }
            
            for (x, pos) in row.enumerated() {
                if x == row.count - 1 {
                    continue
                }
                if pos == "." {
                    continue
                }
                
                let iterations = min((row.count - 1) - y, (rows.count - 1) - x)
                for i in 1...iterations {
                    if rows[y+i][x+i] == "#" && rows[y][x+i] == "#" && rows[y+i][x] == "#" {
                        sum += 1
                    }
                }
            }
        }
        
        return sum
    }
    
    func part2() -> Any {
        false
    }
}
