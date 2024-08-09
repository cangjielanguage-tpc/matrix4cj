// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestCholeskyDecomposition{
    @TestCase
    func L1_Test_CholeskyDecomposition_getL_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 9.0, 3.0, 1.0, 5.0],
             [ 3.0, 7.0, 5.0, 1.0],
             [ 1.0, 5.0, 9.0, 2.0],
             [ 5.0, 1.0, 2.0, 6.0]]
                               ))    
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        var A_Matrix_CD_L=A_Matrix_CD.getL()
         var expected_L=Matrix(Array<Array<Float64>>(
             [[3.0, 0.0, 0.0, 0.0],
              [1.0, 2.449489742783178, 0.0, 0.0],
              [0.3333333333333333,1.905158688831361, 2.293307493394477, 0.0],
              [1.6666666666666667, -0.27216552697590873, 0.8559527968303332, 1.5541856252541002]]
         ) )
         var rows=A_Matrix_CD_L.getRowDimension()
         var cols=A_Matrix_CD_L.getColumnDimension()
         for(i in 0..rows){
             for (j in 0..cols){
                 @Assert(abs(expected_L.get(i,j)-A_Matrix_CD_L.get(i,j))<1e-6,true)
             }
         }
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_getL_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        var A_Matrix_CD_L=A_Matrix_CD.getL()
         var rows=A_Matrix_CD_L.getRowDimension()
         var cols=A_Matrix_CD_L.getColumnDimension()
         for(i in 0..rows){
             for (j in 0..cols){
                 @Assert(abs(A_Matrix.get(i,j)-A_Matrix_CD_L.get(i,j))<1e-6,true)
             }
         }
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_getL_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        var A_Matrix_CD_L=A_Matrix_CD.getL()
        var rows=A_Matrix_CD_L.getRowDimension()
        var cols=A_Matrix_CD_L.getColumnDimension()
        var expected_L=Matrix(Array<Array<Float64>>(
             [[0.0, 0.0, 0.0, 0.0],
              [Float64.NaN, Float64.NaN, 0.0,         0.0],
              [Float64.NaN, Float64.NaN, Float64.NaN, 0.0],
              [Float64.NaN, Float64.NaN, Float64.NaN, Float64.NaN]]
         ) )
         for(i in 0..rows){
             for (j in 0..cols){
                 if(abs(expected_L.get(i,j)-A_Matrix_CD_L.get(i,j))<1e-6) {
                     @Assert(true)
                 }else if(A_Matrix_CD_L.get(i,j).isNaN() &&  expected_L.get(i,j).isNaN()){
                     @Assert(true)
                 }else{
                     @Assert(false)
                 }
             }
         }
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_isSPD_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 9.0, 3.0, 1.0, 5.0],
             [ 3.0, 7.0, 5.0, 1.0],
             [ 1.0, 5.0, 9.0, 2.0],
             [ 5.0, 1.0, 2.0, 6.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        @Assert(A_Matrix_CD.isSPD(),true)
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_isSPD_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[2.0, 5.0, 8.0, 7.0],
             [5.0, 2.0, 2.0, 8.0],
             [7.0, 5.0, 6.0, 6.0],
             [5.0, 4.0, 4.0, 8.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        @Assert(A_Matrix_CD.isSPD(),false)

    }
    @TestCase
    func L1_Test_CholeskyDecomposition_isSPD_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        @Assert(A_Matrix_CD.isSPD(),false)
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_isSPD_04(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        @Assert(A_Matrix_CD.isSPD(),true)
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_Function_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 9.0, 3.0, 1.0, 5.0],
             [ 3.0, 7.0, 5.0, 1.0],
             [ 1.0, 5.0, 9.0, 2.0],
             [ 5.0, 1.0, 2.0, 6.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        var B_Tmp = Array<Float64>(
            [1.0, 1.0, 1.0, 1.0]
        )
        var B_Matrix=Matrix(B_Tmp,4)
        var X_Solve=A_Matrix_CD.solve(B_Matrix)
        var AX=A_Matrix.times(X_Solve)
        @Assert(AX.getRowDimension(),B_Matrix.getRowDimension())
        @Assert(AX.getColumnDimension(),B_Matrix.getColumnDimension())
        var rows=AX.getRowDimension()
        var cols=AX.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(AX.get(i,j)-B_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_solve_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 9.0, 3.0, 1.0, 5.0],
             [ 3.0, 7.0, 5.0, 1.0],
             [ 1.0, 5.0, 9.0, 2.0],
             [ 5.0, 1.0, 2.0, 6.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        var B_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                               ))
        var X_Matrix=A_Matrix_CD.solve(B_Matrix)
        @Assert(X_Matrix.getRowDimension(),B_Matrix.getRowDimension())
        @Assert(X_Matrix.getColumnDimension(),B_Matrix.getColumnDimension())
        var rows=X_Matrix.getRowDimension()
        var cols=X_Matrix.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(X_Matrix.get(i,j)-B_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_solve_04(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 9.0, 3.0, 1.0, 5.0],
             [ 3.0, 7.0, 5.0, 1.0],
             [ 1.0, 5.0, 9.0, 2.0],
             [ 5.0, 1.0, 2.0, 6.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        var B_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                               ))
        var X_Matrix=A_Matrix_CD.solve(B_Matrix)
        var Expected_X_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.3075801749271138, -0.1851311953352771,0.12827988338192428, -0.26822157434402344],
             [ -0.18513119533527708,0.34839650145772616,-0.20991253644314878, 0.16618075801749282],
             [0.1282798833819243, -0.20991253644314883, 0.24781341107871727, -0.15451895043731786],
             [-0.26822157434402344,0.16618075801749285, -0.15451895043731786, 0.41399416909621]]
                               ))
        @Assert(X_Matrix.getRowDimension(),B_Matrix.getRowDimension())
        @Assert(X_Matrix.getColumnDimension(),B_Matrix.getColumnDimension())
        var rows=X_Matrix.getRowDimension()
        var cols=X_Matrix.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(X_Matrix.get(i,j)-Expected_X_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L1_Test_CholeskyDecomposition_solve_05(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                               ))
        var A_Matrix_CD=CholeskyDecomposition(A_Matrix)
        var B_Matrix=Matrix(Array<Array<Float64>>(
            [[ 9.0, 3.0, 1.0, 5.0],
             [ 3.0, 7.0, 5.0, 1.0],
             [ 1.0, 5.0, 9.0, 2.0],
             [ 5.0, 1.0, 2.0, 6.0]]
                               ))
        var X_Matrix=A_Matrix_CD.solve(B_Matrix)
        @Assert(X_Matrix.getRowDimension(),B_Matrix.getRowDimension())
        @Assert(X_Matrix.getColumnDimension(),B_Matrix.getColumnDimension())
        var rows=X_Matrix.getRowDimension()
        var cols=X_Matrix.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(X_Matrix.get(i,j)-B_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
}