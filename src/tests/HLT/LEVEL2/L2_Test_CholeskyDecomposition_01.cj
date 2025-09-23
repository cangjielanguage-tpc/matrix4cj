// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

package matrix4cj.tests.HLT.LEVEL2

import matrix4cj.*
import std.math.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class TestCholeskyDecomposition {
    @TestCase
    func L2_Test_CholeskyDecomposition_solve_02(): Unit {
        var A_Matrix = Matrix(
            [
                [2.0, 5.0, 8.0, 7.0],
                [5.0, 2.0, 2.0, 8.0],
                [7.0, 5.0, 6.0, 6.0],
                [5.0, 4.0, 4.0, 8.0]
            ]
        )
        var A_Matrix_CD = CholeskyDecomposition(A_Matrix)
        var B_Tmp: Array<Float64> = [1.0, 1.0, 1.0, 1.0]

        var B_Matrix = Matrix(B_Tmp, rowNum: 4)
        try {
            A_Matrix_CD.solve(B_Matrix)
            @Assert(false)
        } catch (e: Matrix4cjException) {
            if (e.toString().contains("Matrix is not symmetric positive definite.")) {
                @Assert(true)
            } else {
                @Assert(false)
            }
        }
    }
    @TestCase
    func L2_Test_CholeskyDecomposition_solve_06(): Unit {
        var A_Matrix = Matrix(
            [
                [0.0, 0.0, 0.0, 0.0],
                [0.0, 0.0, 0.0, 0.0],
                [0.0, 0.0, 0.0, 0.0],
                [0.0, 0.0, 0.0, 0.0]
            ]
        )
        var A_Matrix_CD = CholeskyDecomposition(A_Matrix)
        var B_Matrix = Matrix(
            [
                [9.0, 3.0, 1.0, 5.0],
                [3.0, 7.0, 5.0, 1.0],
                [1.0, 5.0, 9.0, 2.0],
                [5.0, 1.0, 2.0, 6.0]
            ]
        )
        try {
            A_Matrix_CD.solve(B_Matrix)
            @Assert(false)
        } catch (e: Matrix4cjException) {
            if (e.toString().contains(" Matrix is not symmetric positive definite.")) {
                @Assert(true)
            } else {
                @Assert(false)
            }
        }
    }
}
