import Testing

@testable import AdventOfCode

struct Day03Tests {
    // Smoke test data provided in the challenge question
    let testData = """
    #...#
    .....
    .....
    .....
    #...#
    """
    
    let testData2 = """
    .#..#
    .....
    .....
    .#..#
    .....
    """
    
    let testData3 = """
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """
    
    let testData4 = """
        .##..
        .##.#
        .....
        #.##.
        ..##.
        """
    
    @Test func testPart1() async throws {
        let challenge = Day03(data: testData)
        #expect(String(describing: challenge.part1()) == "1")
        
        let challenge2 = Day03(data: testData2)
        #expect(String(describing: challenge2.part1()) == "1")
        
        let challenge3 = Day03(data: testData3)
        #expect(String(describing: challenge3.part1()) == "1")
        
        let challenge4 = Day03(data: testData4)
        #expect(String(describing: challenge4.part1()) == "2")
    }
    
    @Test func testPart2() async throws {
        let challenge = Day03(data: testData)
        #expect(String(describing: challenge.part2()) == "55")
    }
}
