import Algorithms
import Foundation

struct Day06: AdventDay {
    var data: String
    
    var lines: [String] {
        data.split(separator: "\n").compactMap {
            String($0)
        }
    }
    
    
    func part1() -> Any {
        var vertexes: [Int: Set<Int>] = [:]
        
        for line in lines {
            let sides = line.split(separator: "-")
            let vertex = Int(sides[0])!
            let destinations = sides[1].split(separator: ",")
            for destination in destinations {
                let dest = Int(destination)!
                if vertexes[vertex] == nil {
                    vertexes[vertex] = []
                }
                vertexes[vertex]?.insert(dest)
                if vertexes[dest] == nil {
                    vertexes[dest] = []
                }
                vertexes[dest]?.insert(vertex)
            }
        }
        
        var corners: [Int] = []
        for (vertex, connections) in vertexes {
            if connections.count == 2 {
                corners.append(vertex)
            }
        }
        
        while vertexes.count > 1 {
            var copyVertexes = vertexes
            for (vertex, connections) in vertexes {
                if connections.count < 4 {
                    for connection in connections {
                        copyVertexes[connection]?.remove(vertex)
                    }
                    copyVertexes[vertex] = nil
                }
            }
            vertexes = copyVertexes
        }
        
        return vertexes.keys.first!
    }
    
    func part2() -> Any {
        false
    }
}
