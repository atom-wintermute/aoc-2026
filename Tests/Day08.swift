import Testing

@testable import AdventOfCode

struct Day08Tests {
    // Smoke test data provided in the challenge question
    let testData = """
    Seed: abcde
    Password start: 60
    Password length: 8
    """
    
    @Test func testPart1() async throws {
        let challenge = Day08(data: testData)
        #expect(String(describing: challenge.part1()) == "dceacbed")
    }
}
