// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

main(): Int64 {
    let tester = MatrixTester08()
    let test = tester.asTestSuite().runTests()
    test.failedCount + test.errorCount
}

@Test
public class MatrixTester08 {
    @TestCase
    func Matrix_timesEquals01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.timesEquals(2.0)
        @Assert(B.getArray()[0][0], 2.0)
    }

    @TestCase
    func Matrix_times_Jama_Matrix01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.times(C)
        @Assert(B.getArray()[0][0], 31.0)
    }

    @TestCase
    func Matrix_times01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[451.0, 112.0, 133.0], [4.0, 45.0, 56.0], [4.0, 15.0, 6.0]]
        array2 = [[2.0, 782.0, 13.0], [314.0, 55.0, 13.0], [4.0, 25.0, 6.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.times(C)
        @Assert(B.getArray()[1][0], 14362.0)
    }

    @TestCase
    func Matrix_lu01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.lu()
        @Assert(B.getL().getRowDimension(), 3)
        @Assert(B.getL().getColumnDimension(), 3)
    }

     @TestCase
    func Matrix_lu02(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.lu().getU()
        @Assert(B.getRowDimension(), 3)
        @Assert(B.getColumnDimension(), 3)
    }

    @TestCase
    func Matrix_lu03(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.lu()
        @Assert(B.getPivot()[0], 2)
        @Assert(B.getDoublePivot()[0], 2.0)
    }

    @TestCase
    func Matrix_qr01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.qr()
        let strH1 = B.getH().getArray()[0][0]
        let strH2 = 1.1230914909793328

        let strR1 = B.getR().getArray()[0][0]
        let strR2 = -8.12403840463596

        let strQ1 = B.getQ().getArray()[0][0]
        let strQ2 = -0.12309149097933281
        @Assert(strH1, strH2)
        @Assert(strR1, strR2)
        @Assert(strQ1, strQ2)
    }

    @TestCase
    func Matrix_qr02(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array =  [[211.0, 122.0, 23.0], [46.0, 54.0, 6.0], [65.0, 64.0, 466.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.qr()
        B.isFullRank()
        @Assert(B.isFullRank(), true)
        var c = B.solve(C)
        @Assert(c.getArray()[0][0], -0.06628901603126944)
    }
}
