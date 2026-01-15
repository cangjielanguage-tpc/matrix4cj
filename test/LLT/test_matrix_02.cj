// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

main(): Int64 {
    let tester = MatrixTester02()
    let test = tester.asTestSuite().runTests()
    test.failedCount + test.errorCount
}

@Test
public class MatrixTester02 {
    @TestCase
    func Matrix_getRowPackedCopy01(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getRowPackedCopy()
        @Assert(B.size, array[0].size + array[1].size + array[2].size)
    }

    @TestCase
    func Matrix_getRowPackedCopy02(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[73.0, 38.0, 10.0]]
        A = Matrix(array)
        B = A.getRowPackedCopy()
        @Assert(B.size, array[0].size)
    }

    @TestCase
    func Matrix_getRowPackedCopy03(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[10.0, 21.0, 10.0]]
        A = Matrix(array)
        B = A.getRowPackedCopy()
        @Assert(B, [10.0, 21.0, 10.0])
    }

    @TestCase
    func Matrix_getRowPackedCopy04(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[3.0, 1.0, 19.0]]
        A = Matrix(array)
        B = A.getRowPackedCopy()
        @Assert(B, [3.0, 1.0, 19.0])
    }

    @TestCase
    func Matrix_getRowDimension01(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getRowDimension()
        @Assert(B, 3)
    }

    @TestCase
    func Matrix_getRowDimension02(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[18.0, 28.0, 233.0]]
        A = Matrix(array)
        B = A.getRowDimension()
        @Assert(B, 1)
    }

    @TestCase
    func Matrix_getRowDimension03(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[18.0, 6.0, 88.0], [5.0, 16.0, 89.0]]
        A = Matrix(array)
        B = A.getRowDimension()
        @Assert(B, 2)
    }

    @TestCase
    func Matrix_getRowDimension04(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[18.0, 6.0, 88.0], [5.0, 16.0, 89.0], [15.0, 5.0, 100.0]]
        A = Matrix(array)
        B = A.getRowDimension()
        @Assert(B, 3)
    }

    @TestCase
    func Matrix_getColumnDimension01(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getColumnDimension()
        @Assert(B, 3)
    }

    @TestCase
    func Matrix_getColumnDimension02(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[24.0, 21.0, 34.0], [42.0, 5.0, 644.0]]
        A = Matrix(array)
        B = A.getColumnDimension()
        @Assert(B, 3)
    }

    @TestCase
    func Matrix_getColumnDimension03(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[24.0, 21.0, 34.0], [42.0, 5.0, 698.0]]
        A = Matrix(array)
        B = A.getColumnDimension()
        @Assert(B, 3)
    }

    @TestCase
    func Matrix_getColumnDimension04(): Unit {
        var A: Matrix
        var B: Int64
        var array: Array<Array<Float64>>
        array = [[90.0, 51.0, 22.0]]
        A = Matrix(array)
        B = A.getColumnDimension()
        @Assert(B, 3)
    }

    @TestCase
    func Matrix_get01(): Unit {
        var A: Matrix
        var B: Float64
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.get(1, 1)
        @Assert(B, array[1][1])
    }

    @TestCase
    func Matrix_get02(): Unit {
        var A: Matrix
        var B: Float64
        var array: Array<Array<Float64>>
        array = [[123.0, 422.0], [49.0, 985.0]]
        A = Matrix(array)
        B = A.get(0, 0)
        @Assert(B, 123.0)
    }

    @TestCase
    func Matrix_get03(): Unit {
        var A: Matrix
        var B: Float64
        var array: Array<Array<Float64>>
        array = [[110.0, 21.0, 37.0], [74.0, 51.0, 64.0], [27.0, 81.0, 101.0]]
        A = Matrix(array)
        B = A.get(2, 2)
        @Assert(B, 101.0)
    }

    @TestCase
    func Matrix_get04(): Unit {
        var A: Matrix
        var B: Float64
        var C: Matrix = Matrix([1.0, 21.0, 12.0], 1)
        var D: Matrix = Matrix(1,1, 1.1)
        var array: Array<Array<Float64>>
        array = [[1.0, 21.0, 12.0], [27.0, 3.0, 32.0]]
        A = Matrix(array)
        B = A.get(1, 2)
        @Assert(B, 32.0)
    }

    @TestCase
    func Matrix_getMatrix_int_int_int_int01(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getMatrix(0, 1, 0, 1)
        @Assert(B.getRowDimension(), 2)
        @Assert(B.getColumnDimension(), 2)
    }

    @TestCase
    func Matrix_getMatrix_int_int_int_int02(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[21.0, 45.0, 34.0], [74.0, 84.0, 90.0]]
        A = Matrix(array)
        B = A.getMatrix(1, 1, 1, 0)
        @Assert(B.getRowDimension(), 1)
        @Assert(B.getColumnDimension(), 0)
    }

    @TestCase
    func Matrix_getMatrix_int_int_int_int03(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getMatrix(0, 0, 0, 0)
        @Assert(B.getArray(), [[1.0]])
        @Assert(B.getRowDimension(), 1)
        @Assert(B.getColumnDimension(), 1)
    }

    @TestCase
    func Matrix_getMatrix_int_int_int_int04(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[11.0, 12.0, 13.0], [76.0, 18.0, 10.0]]
        A = Matrix(array)
        B = A.getMatrix(1, 1, 1, 1)
        @Assert(B.getArray(), [[18.0]])
        @Assert(B.getRowDimension(), 1)
        @Assert(B.getColumnDimension(), 1)
    }

    @TestCase
    func Matrix_getMatrix01(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getMatrix(0, 1, 0, 1)
        @Assert(B.getRowDimension(), 2)
        @Assert(B.getColumnDimension(), 2)
    }

    @TestCase
    func Matrix_getMatrix02(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[74.0, 45.0, 510.0]]
        A = Matrix(array)
        B = A.getMatrix(0, 0, 0, 0)
        @Assert(B.getRowDimension(), 1)
        @Assert(B.getColumnDimension(), 1)
    }

    @TestCase //diff ts
    func Matrix_getMatrix03(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[74.0, 45.0, 510.0]]
        A = Matrix(array)
        var flag = false
        try {
            B = A.getMatrix(12, 2, 6, 0)
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag,true)
    }

    @TestCase //diff ts
    func Matrix_getMatrix04(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[31.0, 3.0, 33.0]]
        A = Matrix(array)
        var flag = false
        try {
            B = A.getMatrix(35, 2, 4, 7)
        } catch (e: Exception) {
            flag = true
        }
        @Assert(flag,true)
    }

    @TestCase
    func Matrix_getMatrix_int_A_int_A01(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getMatrix([0, 1], [0, 1])
        @Assert(B.getRowDimension(), 2)
        @Assert(B.getColumnDimension(), 2)
    }

    @TestCase
    func Matrix_getMatrix_int_A_int_A02(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[24.0, 35.0, 6.0], [7.0, 38.0, 140.0]]
        A = Matrix(array)
        B = A.getMatrix([1, 0], [1, 1])
        @Assert(B.getRowDimension(), 2)
        @Assert(B.getColumnDimension(), 2)
    }

    @TestCase
    func Matrix_getMatrix_int_A_int_A03(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[11.0, 132.0, 62.0], [57.0, 34.0, 2.0]]
        A = Matrix(array)
        B = A.getMatrix([0, 0], [0, 0])
        @Assert(B.getRowDimension(), 2)
    }

    @TestCase
    func Matrix_getMatrix_int_A_int_A04(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[11.0, 25.0, 62.0], [9.0, 1.0, 52.0]]
        A = Matrix(array)
        B = A.getMatrix([1, 1], [1, 1])
        @Assert(B.getArray(), [[1.0,1.0],[1.0,1.0]])
        @Assert(B.getRowDimension(), 2)
        @Assert(B.getColumnDimension(), 2)
    }
}
