import Boundary
import Testing

enum `Boundary Comparison Tests` {}

extension `Boundary Comparison Tests` {
    @Suite
    struct `Boundary edges compare according to their rank` {
        @Test
        func `boundaries retain rank ordering`() {
            #expect(Boundary.Edge.allCases.sorted() == Boundary.Edge.allCases)
            #expect(Boundary.Corner.allCases.sorted() == Boundary.Corner.allCases)
            #expect([Boundary.Edge.right, .bottom, .left, .top].sorted() == [.top, .left, .bottom, .right])
            #expect([Boundary.Corner.bottomRight, .bottomLeft, .topRight, .topLeft].sorted() == [.topLeft, .topRight, .bottomLeft, .bottomRight])
        }
    }
}
