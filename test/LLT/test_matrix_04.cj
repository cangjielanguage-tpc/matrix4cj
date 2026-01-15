// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

main(): Int64 {
    let tester = MatrixTester04()
    let test = tester.asTestSuite().runTests()
    test.failedCount + test.errorCount
}

@Test
public class MatrixTester04 {
    @TestCase
    func Matrix_setMatrix_int_A_int_A_Jama_Matrix01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[10.0, 20.0, 30.0], [40.0, 50.0, 60.0], [70.0, 80.0, 100.0]]
        A = Matrix(array)
        var C = Matrix(array2);
        A.setMatrix([0,1],[0,1],C)
        @Assert(A.getArray()[0][1],array2[0][1])
    }

    @TestCase
    func Matrix_setMatrix_int_A_int_int_Jama_Matrix01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[10.0, 20.0, 30.0], [40.0, 50.0, 60.0], [70.0, 80.0, 100.0]]
        A = Matrix(array)
        var C = Matrix(array2);
        A.setMatrix([0,1],0,1,C)
        @Assert(A.getArray()[0][1],array2[0][1])
    }

    @TestCase
    func Matrix_setMatrix_int_int_int_A_Jama_Matrix01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[10.0, 20.0, 30.0], [40.0, 50.0, 60.0], [70.0, 80.0, 100.0]]
        A = Matrix(array)
        var C = Matrix(array2);
        A.setMatrix(0,1,[0,1],C)
        @Assert(A.getArray()[0][1],array2[0][1])
    }

    @TestCase
    func Matrix_transpose01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.transpose()
        @Assert(A.getArray()[1][0],B.getArray()[0][1])
    }

    @TestCase
    func Matrix_norm101(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.norm1()
        @Assert(B, 19.0)
    }
}
