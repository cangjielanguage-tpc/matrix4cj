// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

package matrix4cj.tests.HLT.LEVEL1

import matrix4cj.*
import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class TestMatrix11 {
    @TestCase
    func L0_Test_Matrix_trace_01(): Unit {
        var matrix01 = Matrix(
            [
                [1.80, 2.88, 2.05, -0.89],
                [5.25, -2.95, -0.95, -3.80],
                [1.58, -2.69, -2.90, -1.04],
                [-1.11, -0.66, -0.59, 0.80]
            ]
        )
        var re = matrix01.trace()
        @Assert(re,-3.25)
    }
    @TestCase
    func L0_Test_Matrix_trace_02(): Unit {
        var matrix01 = Matrix(
            [
                [0.0, 0.0, 0.0, 0.0],
                [0.0, 0.0, 0.0, 0.0],
                [0.0, 0.0, 0.0, 0.0],
                [0.0, 0.0, 0.0, 0.0]
            ]
        )
        var re = matrix01.trace()
        @Assert(re,0.0)
    }
    @TestCase
    func L0_Test_Matrix_trace_03(): Unit {
        var matrix01 = Matrix([[1.80, 2.88, 2.80, 2.88], [-1.11, -0.66, -2.11, -1.66]])
        var re = matrix01.trace()
        @Assert(re,1.1400000000000001)
    }
    @TestCase
    func L0_Test_Matrix_trace_04(): Unit {
        var matrix01 = Matrix(
            [
                [1.80, 2.88],
                [2.80, 2.88],
                [-1.11, -0.66],
                [-2.11, -1.66]
            ]
        )
        var re = matrix01.trace()
        @Assert(re,4.68)
    }
}
