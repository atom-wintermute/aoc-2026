import Testing

@testable import AdventOfCode

struct Day02Tests {
    // Smoke test data provided in the challenge question
    let testData = """
    groovyyoyo
    """
    
    @Test func testPart1() async throws {
        let challenge = Day02(data: testData)
        #expect(String(describing: challenge.part1()) == "16")
    }
    
    @Test func testPart2() async throws {
        let challenge = Day02(data: testData)
        #expect(String(describing: challenge.part2()) == "55")
    }
}
