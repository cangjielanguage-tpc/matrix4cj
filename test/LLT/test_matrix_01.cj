// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

main(): Int64 {
    let tester = MatrixTester01()
    let test = tester.asTestSuite().runTests()
    test.failedCount + test.errorCount
}

@Test
public class MatrixTester01 {
    @TestCase
    func Matrix_constructor(): Unit {
        var A: ?Matrix = None
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        @Assert(A.isSome())
    }

    @TestCase
    func Matrix_constructWithCopy01(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = Matrix.constructWithCopy(array)
        @Assert(A.getRowDimension(),B.getRowDimension())
        @Assert(A.getColumnDimension(),B.getColumnDimension())
    }

    @TestCase
    func Matrix_constructWithCopy02(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[40.0, 50.0, 60.0], [70.0, 80.0, 10.0]]
        A = Matrix(array)
        B = Matrix.constructWithCopy(array)
        @Assert(A.getRowDimension(),B.getRowDimension())
        @Assert(A.getColumnDimension(),B.getColumnDimension())
    }

    @TestCase
    func Matrix_constructWithCopy03(): Unit {
        var array: Array<Array<Float64>>
        array = [[40.0, 50.0, 60.0], [70.0, 80.0, 10.0]]
        var constructWithCopy = Matrix.constructWithCopy(array)
        @Assert(constructWithCopy.getRowDimension(),2)
    }

    @TestCase
    func Matrix_constructWithCopy04(): Unit {
        var array: Array<Array<Float64>>
        array = [[23.0, 12.0, 66.0], [5.0, 66.0, 992.0]]
        var constructWithCopy = Matrix.constructWithCopy(array)
        @Assert(constructWithCopy.getRowDimension(),2)
    }

    @TestCase
    func Matrix_copy01(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.copy()
        @Assert(A.getRowDimension(),B.getRowDimension())
        @Assert(A.getColumnDimension(),B.getColumnDimension())
    }

    @TestCase
    func Matrix_copy02(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[41.0, 15.0, 16.0]]
        A = Matrix(array)
        B = A.copy()
        @Assert(A.getRowDimension(),B.getRowDimension())
        @Assert(A.getColumnDimension(),B.getColumnDimension())
    }

    @TestCase
    func Matrix_copy03(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[411.0, 123.0, 161.0]]
        A = Matrix(array)
        B = A.copy()
        @Assert(B.getArray(),array)
        @Assert(B.getRowDimension(),1)
        @Assert(B.getColumnDimension(),3)
    }

    @TestCase
    func Matrix_copy04(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[81.0, 1.0, 10.0]]
        A = Matrix(array)
        B = A.copy()
        @Assert(B.getArray(),array)
        @Assert(B.getRowDimension(),1)
        @Assert(B.getColumnDimension(),3)
    }

    @TestCase
    func Matrix_clone01(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = (A.clone() as Matrix).getOrThrow()
        @Assert(A.getRowDimension(),B.getRowDimension())
        @Assert(A.getColumnDimension(),B.getColumnDimension())
    }

    @TestCase
    func Matrix_clone02(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [5.0, 55.0, 9.0]]
        A = Matrix(array)
        B = (A.clone() as Matrix).getOrThrow()
        @Assert(A.getRowDimension(),B.getRowDimension())
        @Assert(A.getColumnDimension(),B.getColumnDimension())
    }

    @TestCase
    func Matrix_clone03(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [5.0, 55.0, 9.0]]
        A = Matrix(array)
        B = (A.clone() as Matrix).getOrThrow()
        @Assert(B.getArray(),array)
        @Assert(B.getRowDimension(),2)
        @Assert(B.getColumnDimension(),3)
    }

    @TestCase
    func Matrix_clone04(): Unit {
        var A: Matrix
        var B: Matrix
        var array: Array<Array<Float64>>
        array = [[16.0, 466.0, 100.0], [4.0, 60.0, 98.0]]
        A = Matrix(array)
        B = (A.clone() as Matrix).getOrThrow()
        @Assert(B.getArray(),array)
        @Assert(B.getRowDimension(),2)
        @Assert(B.getColumnDimension(),3)
    }

    @TestCase
    func Matrix_getArray01(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getArray()
        @Assert(B.size, array.size)
        @Assert(B[0][0], array[0][0])
        @Assert(B[0][1], array[0][1])
        @Assert(B[0][2], array[0][2])
        @Assert(B[1][0], array[1][0])
        @Assert(B[1][1], array[1][1])
        @Assert(B[1][2], array[1][2])
        @Assert(B[2][0], array[2][0])
        @Assert(B[2][1], array[2][1])
        @Assert(B[2][2], array[2][2])
    }

    @TestCase
    func Matrix_getArray02(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[24.0, 5.0, 16.0], [71.0, 38.0, 90.0]]
        A = Matrix(array)
        B = A.getArray()
        @Assert(B.size, array.size)
        @Assert(B[0][0], array[0][0])
        @Assert(B[0][1], array[0][1])
        @Assert(B[0][2], array[0][2])
        @Assert(B[1][0], array[1][0])
        @Assert(B[1][1], array[1][1])
        @Assert(B[1][2], array[1][2])
    }

    @TestCase
    func Matrix_getArray03(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[24.0, 5.0, 16.0], [71.0, 38.0, 90.0]]
        A = Matrix(array)
        B = A.getArray()
        @Assert(B, array)
    }

    @TestCase
    func Matrix_getArray04(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[1.0, 53.0, 31.0], [11.0, 90.0, 100.0]]
        A = Matrix(array)
        B = A.getArray()
        @Assert(B, array)
    }

    @TestCase
    func Matrix_getArrayCopy01(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getArrayCopy()
        @Assert(B.size, array.size)
        @Assert(B[0][0], array[0][0])
        @Assert(B[0][1], array[0][1])
        @Assert(B[0][2], array[0][2])
        @Assert(B[1][0], array[1][0])
        @Assert(B[1][1], array[1][1])
        @Assert(B[1][2], array[1][2])
        @Assert(B[2][0], array[2][0])
        @Assert(B[2][1], array[2][1])
        @Assert(B[2][2], array[2][2])
    }

    @TestCase
    func Matrix_getArrayCopy02(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[37.0, 32.0, 66.0]]
        A = Matrix(array)
        B = A.getArrayCopy()
        @Assert(B.size, array.size)
        @Assert(B[0][0], array[0][0])
        @Assert(B[0][1], array[0][1])
        @Assert(B[0][2], array[0][2])
    }

    @TestCase
    func Matrix_getArrayCopy03(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[37.0, 32.0, 66.0]]
        A = Matrix(array)
        B = A.getArrayCopy()
        @Assert(B, array)
    }

    @TestCase
    func Matrix_getArrayCopy04(): Unit {
        var A: Matrix
        var B: Array<Array<Float64>>
        var array: Array<Array<Float64>>
        array = [[100.0, 120.0, 3.0], [423.0, 15.0, 62.0], [7.0, 28.0, 110.0]]
        A = Matrix(array)
        B = A.getArrayCopy()
        @Assert(B, array)
    }

    @TestCase
    func Matrix_getColumnPackedCopy01(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        A = Matrix(array)
        B = A.getColumnPackedCopy()
        @Assert(B.size, array[0].size + array[1].size + array[2].size)
    }

    @TestCase
    func Matrix_getColumnPackedCopy02(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[91.0, 9.0, 34.0], [43.0, 34.0, 70.0]]
        A = Matrix(array)
        B = A.getColumnPackedCopy()
        @Assert(B.size, array[0].size + array[1].size)
    }

    @TestCase
    func Matrix_getColumnPackedCopy03(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[1.0, 21.0, 31.0], [4.0, 5.0, 16.0], [73.0, 83.0, 100.0]]
        A = Matrix(array)
        B = A.getColumnPackedCopy()
        @Assert(B,[1.0,4.0,73.0,21.0,5.0,83.0,31.0,16.0,100.0] )
    }

    @TestCase
    func Matrix_getColumnPackedCopy04(): Unit {
        var A: Matrix
        var B: Array<Float64>
        var array: Array<Array<Float64>>
        array = [[19.0, 3.0, 45.0], [12.0, 1.0, 25.0]]
        A = Matrix(array)
        B = A.getColumnPackedCopy()
        @Assert(B,[19.0,12.0,3.0,1.0,45.0,25.0] )
    }
}
