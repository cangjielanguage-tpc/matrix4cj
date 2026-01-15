// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

main(): Int64 {
    let tester = MatrixTester05()
    let test = tester.asTestSuite().runTests()
    test.failedCount + test.errorCount
}

@Test
public class MatrixTester05 {
    @TestCase
    func Matrix_norm201(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.norm2()
        @Assert(B,17.412505166808597)
    }

    @TestCase
    func Matrix_norm202(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[154.0, 42.0, 354.0], [73.0, 83.0, 130.0]]
        A = Matrix(array)
        var B = A.norm2()
        @Assert(B,419.44250652956214)
    }

    @TestCase
    func Matrix_norm203(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[122.0, 22.0, 23.0], [4.0, 5.0, 62.0], [2.0, 28.0, 110.0]]
        A = Matrix(array)
        var B = A.norm2()
        @Assert(B,142.31905056441016)
    }

    @TestCase
    func Matrix_norm204(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[32.0, 21.0, 22.0], [2.0, 28.0, 143.0]]
        A = Matrix(array)
        var B = A.norm2()
        @Assert(B,148.18204586425705)
    }

    @TestCase
    func Matrix_normInf01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.normInf()
        @Assert(B,25.0)
    }

    @TestCase
    func Matrix_normF01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.normF()
        @Assert(B,17.435595774162696)
    }

    @TestCase
    func Matrix_uminus01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.uminus()
        @Assert(B.getArray()[0][0],-1.0)
    }

    @TestCase
    func Matrix_plus01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.plus(C)
        @Assert(B.getArray()[0][0],array[0][0] + array2[0][0])
    }
}
