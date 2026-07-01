// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main

package matrix4cj.tests.LLT

import std.unittest.*
import std.unittest.testmacro.*
import matrix4cj.*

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
        A[[0, 1], [0, 1]] = C[[0, 1], [0, 1]]
        @Assert(A[0, 1],array2[0][1])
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
        A[[0, 1], 0..=1] = C[[0, 1], 0..=1]
        @Assert(A[0, 1],array2[0][1])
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
        A[0..=1,[0,1]] = C[0..=1,[0,1]]
        @Assert(A[0, 1],array2[0][1])
    }

    @TestCase
    func Matrix_transpose01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.transpose()
        @Assert(A[1, 0],B[0, 1])
    }

    @TestCase
    func Matrix_norm101(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.normL1()
        @Assert(B, 19.0)
    }
}
