// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

main(): Int64 {
    let tester = MatrixTester07()
    let test = tester.asTestSuite().runTests()
    test.failedCount + test.errorCount
}

@Test
public class MatrixTester07 {
    @TestCase
    func Matrix_arrayRightDivide01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.arrayRightDivide(C)
        @Assert(B.getArray()[0][0], 0.5)
    }

    @TestCase
    func Matrix_arrayRightDivide02(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[57.0, 88.0, 190.0]]
        array2 = [[71.0, 8.0, 210.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.arrayRightDivide(C)
        @Assert(B.getArray()[0][2], 0.9047619047619048)
    }

    @TestCase
    func Matrix_arrayRightDivideEquals01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.arrayRightDivideEquals(C)
        @Assert(B.getArray()[0][0], 0.5)
    }

    @TestCase
    func Matrix_arrayLeftDivide01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.arrayLeftDivide(C)
        @Assert(B.getArray()[0][0], 2.0)
    }

    @TestCase
    func Matrix_arrayLeftDivideEquals01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.arrayLeftDivideEquals(C)
        @Assert(B.getArray()[0][0], 2.0)
    }

    @TestCase
    func Matrix_times_double01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.times(2.0)
        @Assert(B.getArray()[0][0], 2.0)
    }
}
