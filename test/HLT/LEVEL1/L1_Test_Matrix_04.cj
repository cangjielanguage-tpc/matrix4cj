// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestMatrix{
    @TestCase
    func L0_Test_Matrix_identity_01(): Unit {
        var rows=4
        var cols=3
        var matrix01=Matrix.identity(rows,cols)
        @Assert(matrix01.getRowDimension(),rows)
        @Assert(matrix01.getColumnDimension(),cols)
        for(i in 0..rows){
            for (j in 0..cols){
                if(i==j){
                    @Assert(matrix01.get(i,j),1.0)
                }else{
                    @Assert(matrix01.get(i,j),0.0)
                }
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_identity_02(): Unit {
        var rows=3
        var cols=8
        var matrix01=Matrix.identity(rows,cols)
        @Assert(matrix01.getRowDimension(),rows)
        @Assert(matrix01.getColumnDimension(),cols)
        for(i in 0..rows){
            for (j in 0..cols){
                if(i==j){
                    @Assert(matrix01.get(i,j),1.0)
                }else{
                    @Assert(matrix01.get(i,j),0.0)
                }
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_identity_03(): Unit {
        var rows=0
        var cols=0
        var matrix01=Matrix.identity(rows,cols)
        @Assert(matrix01.getRowDimension(),rows)
        @Assert(matrix01.getColumnDimension(),cols)
    }
    @TestCase
    func L0_Test_Matrix_inverse_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var re_Inv=matrix01.inverse()
        var result=matrix01.times(re_Inv)
        var expected_result=Matrix(Array<Array<Float64>>(
                                        [[1.0, 0.0, 0.0, 0.0],
                                         [0.0, 1.0, 0.0, 0.0],
                                         [0.0, 0.0, 1.0, 0.0],
                                         [0.0, 0.0, 0.0, 1.0]]
                                    ))
        @Assert(result.getRowDimension(),expected_result.getRowDimension())
        @Assert(result.getColumnDimension(),expected_result.getColumnDimension())
        var rows=result.getRowDimension()
        var cols=result.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_result.get(i,j)-result.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_minus_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var result=matrix01.minus(matrix02)
        var expected_matrix=Matrix(Array<Array<Float64>>(
             [[0.0, 0.0, 0.0, 0.0],
              [0.0, 0.0, 0.0, 0.0],
              [0.0, 0.0, 0.0, 0.0],
              [0.0, 0.0, 0.0, 0.0]]
         ))
        @Assert(result.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(result.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=result.getRowDimension()
        var cols=result.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-result.get(i,j))<1e-6,true)
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,false)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_minusEquals_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var result=matrix01.minusEquals(matrix02)
        var expected_matrix=Matrix(Array<Array<Float64>>(
             [[0.0, 0.0, 0.0, 0.0],
              [0.0, 0.0, 0.0, 0.0],
              [0.0, 0.0, 0.0, 0.0],
              [0.0, 0.0, 0.0, 0.0]]
         ))
        @Assert(result.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(result.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=result.getRowDimension()
        var cols=result.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-result.get(i,j))<1e-6,true)
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
}