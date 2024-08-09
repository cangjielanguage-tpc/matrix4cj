// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestMatrix{
    @TestCase
    func L0_Test_Matrix_solve_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
                       [[1.80,  2.88, 2.05, -0.89],
                       [5.25, -2.95, -0.95, -3.80],
                       [1.58, -2.69, -2.90, -1.04],
                       [-1.11, -0.66, -0.59, 0.80]]
                  ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66],
             [2.80,  2.88],
             [-2.11, -1.66]]
        ))
        var result=matrix01.solve(matrix02)
        var expected_matrix=Matrix(Array<Array<Float64>>(
             [[-7.37401904334554,-3.0274780534989425],
              [5.048554806483451,3.9834122782073487],
              [-5.1757603115193955,-4.164142693321251],
              [-12.521016937038643,-6.060365906033143]]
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
    func L0_Test_Matrix_solveTranspose_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
                       [[1.80,  2.88, 2.05, -0.89],
                       [5.25, -2.95, -0.95, -3.80],
                       [1.58, -2.69, -2.90, -1.04],
                       [-1.11, -0.66, -0.59, 0.80]]
                  ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88,2.80,  2.88],
             [-1.11, -0.66,-2.11, -1.66]]
        ))
        var result=matrix01.solveTranspose(matrix02)
        var expected_matrix=Matrix(Array<Array<Float64>>(
             [[10.538712587776526,-6.409561533660765],
              [3.223459398523887,-2.5698894492832687],
              [-0.6362198153315587,1.1031456138771427],
              [29.80866413695882,-19.978522792252843]]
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
    func L0_Test_Matrix_uminus_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var result=matrix01.uminus()
        var expected_matrix=Matrix(Array<Array<Float64>>(
             [[-1.80,  -2.88, -2.05, 0.89],
              [-5.25, 2.95, 0.95, 3.80],
              [-1.58, 2.69, 2.90, 1.04],
              [1.11, 0.66, 0.59, -0.80]]
         ))
        @Assert(result.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(result.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=result.getRowDimension()
        var cols=result.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-result.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_transpose_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var result=matrix01.transpose()
        var expected_result=Matrix(Array<Array<Float64>>(
                                         [[1.80,  5.25, 1.58, -1.11],
                                         [2.88, -2.95, -2.69, -0.66],
                                         [2.05, -0.95, -2.9, -0.59],
                                         [-0.89, -3.8, -1.04,0.8]]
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
}