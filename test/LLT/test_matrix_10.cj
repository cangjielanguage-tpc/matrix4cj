// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main

package matrix4cj.tests.LLT

import std.unittest.*
import std.unittest.testmacro.*
import matrix4cj.*
import std.convert.*

@Test
public class MatrixTester10 {
    @TestCase
    func Matrix_inverse01(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.inverse()
        @Assert(B[0, 0], -0.6666666666666661)
    }

    @TestCase
    func Matrix_det01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.det()
        @Assert(B, -3.0)
    }

    @TestCase
    func Matrix_rank01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.rank()
        @Assert(B, 3)
    }

    @TestCase
    func Matrix_cond01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.cond().format("2.13")
        @Assert(B, "88.4482799206987")
    }

    @TestCase
    func Matrix_trace01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        var B = A.trace()
        @Assert(B, 16.0)
    }

    @TestCase
    func Matrix_random01(): Unit {
        var A: Matrix
        var flag = true
        try {
            let random = Matrix.Random(3, 1);
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }

    @TestCase
    func Matrix_identrunFuncy01(): Unit {
        var A: Matrix
        var flag = true
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        try {
            var B = Matrix.Identity(3, 3);
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag, true)
    }
}
