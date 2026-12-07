import Algorithms
import Foundation

struct Day07: AdventDay {
    var data: String
    
    var lines: [String] {
        data.split(separator: "\n").compactMap {
            String($0)
        }
    }
    
    func part1() -> Any {
        Solver(lines: lines).solvePart1()
        
    }
    
    func part2() -> Any {
        false
    }
}

private final class Solver {
    struct Coordinate {
        let x: Int
        let y: Int
    }
    
    enum Instruction {
        case point(coordinate: Coordinate)
        case between(start: String, end: String)
        case move(x: Int, y: Int, relative: String)
    }
    var coordinates: [String: Coordinate] = [:]
    var instructions: [String: Instruction] = [:]
    
    let lines: [String]
    
    init(lines: [String]) {
        self.lines = lines
    }
    
    func solvePart1() -> Any {
        for line in lines {
            let split = line.split(separator: " is")
            let point = split[0]
            
            let splitBetween = split[1].split(separator: "between ")
            if splitBetween.count == 2 {
                let splitPoints = splitBetween[1].split(separator: " and ")
                instructions[String(point)] = .between(
                    start: String(splitPoints[0]),
                    end: String(splitPoints[1])
                )
                continue
            }
            let splitAt = split[1].split(separator: "at ")
            if splitAt.count == 2 {
                let splitCoordinates = splitAt[1].split(separator: ",")
                instructions[String(point)] = .point(coordinate: Coordinate(
                    x: Int(splitCoordinates[0])!,
                    y: Int(splitCoordinates[1])!
                ))
                coordinates[String(point)] = Coordinate(
                    x: Int(splitCoordinates[0])!,
                    y: Int(splitCoordinates[1])!
                )
                continue
            }
            let splitMove = split[1].split(separator: " from ")
            if splitMove.count == 2 {
                let splitCoordinates = splitMove[0].dropFirst().split(separator: ",")
                instructions[String(point)] = .move(
                    x: Int(splitCoordinates[0])!,
                    y: Int(splitCoordinates[1])!,
                    relative: String(splitMove[1])
                )
                continue
            }
        }
        
        let shovelCoordinate: Coordinate = calculateCoordinate(for: "SHOVEL")
        return "\(shovelCoordinate.x),\(shovelCoordinate.y)"
    }
    
    func calculateCoordinate(for point: String) -> Coordinate {
        if let coordinate = coordinates[point] {
            return coordinate
        }
        
        guard let instruction = instructions[point] else {
            fatalError()
        }
        
        let resultCoordinate: Coordinate
        switch instruction {
        case .point(coordinate: let point):
            resultCoordinate = point
        case .between(start: let start, end: let end):
            var startCoordinate = coordinates[start]
            if startCoordinate == nil {
                startCoordinate = calculateCoordinate(for: start)
            }
            var endCoordinate = coordinates[end]
            if endCoordinate == nil {
                endCoordinate = calculateCoordinate(for: end)
            }
            
            resultCoordinate = .init(
                x: (startCoordinate!.x + endCoordinate!.x) / 2,
                y: (startCoordinate!.y + endCoordinate!.y) / 2
            )
        case .move(x: let x, y: let y, relative: let relative):
            var relativeCoordinate = coordinates[relative]
            if relativeCoordinate == nil {
                relativeCoordinate = calculateCoordinate(for: relative)
            }
            resultCoordinate = .init(
                x: relativeCoordinate!.x + x,
                y: relativeCoordinate!.y + y
            )
        }
        
        coordinates[point] = resultCoordinate
        return resultCoordinate
    }
}
