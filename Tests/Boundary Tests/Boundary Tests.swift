import Boundary
import Testing

enum `Boundary Tests` {}

extension `Boundary Tests` {
    @Suite
    struct `Boundary edges preserve their structure under opposition` {
        @Test
        func `opposites are involutive`() {
            for edge in Boundary.Edge.allCases {
                #expect(edge.opposite.opposite == edge)
            }
            for corner in Boundary.Corner.allCases {
                #expect(corner.opposite.opposite == corner)
            }
        }
    }
}

extension `Boundary Tests` {
    @Suite
    struct Corners {

        @Test
        func `A corner says which side of each axis it lies on`() {
            #expect(Boundary.Corner.allCases.filter(\.isTop) == [.topLeft, .topRight])
            #expect(Boundary.Corner.allCases.filter(\.isLeft) == [.topLeft, .bottomLeft])
        }
    }
}
