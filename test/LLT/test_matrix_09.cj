// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

main(): Int64 {
    let tester = MatrixTester09()
    let test = tester.asTestSuite().runTests()
    test.failedCount + test.errorCount
}

@Test
public class MatrixTester09 {
    @TestCase
    func Matrix_chol02(): Unit {
        var A: Matrix
        var B: CholeskyDecomposition
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[234.0, 45.0, 64.0], [37.0, 228.0, 410.0]]
        array2 = [[43.0, 425.0, 16.0], [17.0, 8.0, 140.0]]
        A = Matrix(array)
        B = A.chol()
        @Assert(B.getL().getArray()[0][0],15.297058540778355)
        @Assert(B.isSPD(),false)
    }

    @TestCase
    func Matrix_chol03(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[4.0, 1.0],[1.0, 3.0]]
        array2 = [[1.0, 1.0],[1.0, 3.0]]
        A = Matrix(array)
        var C = Matrix(array2)
        var B = A.chol().solve(C)
        @Assert(B.getArray()[0][0],0.18181818181818182)
    }

    @TestCase
    func Matrix_svd02(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.svd()
        let strU1 = B.getU().getArray()[0][0]
        let strU2 = 0.20933734352577416
        @Assert(strU1,strU2)
        @Assert(B.getV().getArray()[0][0],0.4646675467797495)
        @Assert(B.getDiagonalValues().getArray()[0][0],17.412505166808597)
    }

    @TestCase
    func Matrix_eig01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.eig()
        @Assert(B.getD().getArray()[0][0],16.707493316124744)
        @Assert(B.getV().getArray()[0][0],0.2235133577278517)
    }

    @TestCase
    func Matrix_eig02(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[124.0, 52.0, 6.0], [73.0, 83.0, 102.0], [173.0, 32.0, 3.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.eig()
        @Assert(B.getD().getArray()[1][0],0.0)
        @Assert(B.getV().getArray()[0][1],-0.6061854035175558)
    }

    @TestCase
    func Matrix_eig03(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 52.0, 6.0], [73.0, 83.0, 10.0], [11.0, 32.0, 3.0]]
        A = Matrix(array)
        var B = A.eig()
        @Assert(B.getD().getArray()[2][0],0.0)
    }

    @TestCase
    func Matrix_eig04(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array =  [[2.0, -1.0, 0.0], [-1.0, 2.0, -1.0], [0.0, -1.0, 2.0]]
        A = Matrix(array)
        var B = A.eig()
        @Assert(B.getV().getArray()[2][2],-0.49999999999999983)
    }

    @TestCase
    func Matrix_solve01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        array2 = [[2.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.solve(C)
        @Assert(B.getArray()[0][0], 0.3333333333333339)
    }

    @TestCase
    func Matrix_solveTranspose01(): Unit {
        var A: Matrix
        var array: Array<Array<Float64>>
        var array2: Array<Array<Float64>>
        array = [[321.0, 132.0, 3.0], [41.0, 5.0, 63.0], [7.0, 34.0, 190.0]]
        array2 = [[2.0, 32.0, 3.0], [41.0, 532.0, 36.0], [73.0, 538.0, 910.0]]
        var C = Matrix(array2);
        A = Matrix(array)
        var B = A.solveTranspose(C)
        @Assert(B.getArray()[0][0], 0.17312102789289516)
    }
}
