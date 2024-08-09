// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestMatrix{
    @TestCase
    func L0_Test_Matrix_setMatrix01_01(): Unit {
         var matrix02=Matrix(Array<Array<Float64>>(
                  [[8.80,  8.88],
                  [8.25, -8.95]]
             ))
         var matrix01=Matrix(Array<Array<Float64>>(
                  [[1.80,  2.88, 2.05, -0.89],
                  [5.25, -2.95, -0.95, -3.80],
                  [1.58, -2.69, -2.90, -1.04],
                  [-1.11, -0.66, -0.59, 0.80]]
             ))
         matrix01.setMatrix(0,2,2,0,matrix02)
         var expected_matrix=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
         ))
        @Assert(matrix01.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(matrix01.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=matrix01.getRowDimension()
        var cols=matrix01.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_setMatrix01_02(): Unit {
        var matrix02=Matrix(Array<Array<Float64>>(
                  [[8.80,  8.88],
                  [8.25, -8.95]]
             ))
        var matrix01=Matrix(Array<Array<Float64>>(
                 [[1.80,  2.88, 2.05, -0.89],
                 [5.25, -2.95, -0.95, -3.80],
                 [1.58, -2.69, -2.90, -1.04],
                 [-1.11, -0.66, -0.59, 0.80]]
            ))
         matrix01.setMatrix(0,1,2,3,matrix02)
         var expected_matrix=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 8.8, 8.88],
             [5.25, -2.95, 8.25, -8.95],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
         ))
        @Assert(matrix01.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(matrix01.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=matrix01.getRowDimension()
        var cols=matrix01.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_setMatrix02_01(): Unit {
          var matrix02=Matrix(Array<Array<Float64>>(
                  [[8.80,  8.88],
                  [8.25, -8.95]]
             ))
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
         matrix01.setMatrix(Array<Int64>([0,2]),Array<Int64>([2,0]),matrix02)
         var expected_matrix=Matrix(Array<Array<Float64>>(
             [[8.88,  2.88, 8.8, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [-8.95, -2.69, 8.25, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
         ))
        @Assert(matrix01.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(matrix01.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=matrix01.getRowDimension()
        var cols=matrix01.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_setMatrix02_02(): Unit {
          var matrix02=Matrix(Array<Array<Float64>>(
                  [[8.80,  8.88],
                  [8.25, -8.95]]
             ))
          var matrix01=Matrix(Array<Array<Float64>>(
                   [[1.80,  2.88, 2.05, -0.89],
                   [5.25, -2.95, -0.95, -3.80],
                   [1.58, -2.69, -2.90, -1.04],
                   [-1.11, -0.66, -0.59, 0.80]]
              ))
          matrix01.setMatrix(Array<Int64>([0,1]),Array<Int64>([2,3]),matrix02)
          var expected_matrix=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 8.8, 8.88],
             [5.25, -2.95, 8.25, -8.95],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
         ))
        @Assert(matrix01.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(matrix01.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=matrix01.getRowDimension()
        var cols=matrix01.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_setMatrix03_01(): Unit {
          var matrix02=Matrix(Array<Array<Float64>>(
                  [[8.80,  8.88],
                  [8.25, -8.95]]
             ))
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
         matrix01.setMatrix(Array<Int64>([0,2]),2,0,matrix02)
         var expected_matrix=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
         ))
        @Assert(matrix01.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(matrix01.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=matrix01.getRowDimension()
        var cols=matrix01.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_setMatrix03_02(): Unit {
          var matrix02=Matrix(Array<Array<Float64>>(
                  [[8.80,  8.88],
                  [8.25, -8.95]]
             ))
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
         matrix01.setMatrix(Array<Int64>([0,1]),2,3,matrix02)
         var expected_matrix=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 8.8, 8.88],
             [5.25, -2.95, 8.25, -8.95],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
         ))
        @Assert(matrix01.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(matrix01.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=matrix01.getRowDimension()
        var cols=matrix01.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_setMatrix04_02(): Unit {
          var matrix02=Matrix(Array<Array<Float64>>(
                  [[8.80,  8.88],
                  [8.25, -8.95]]
             ))
          var matrix01=Matrix(Array<Array<Float64>>(
                   [[1.80,  2.88, 2.05, -0.89],
                   [5.25, -2.95, -0.95, -3.80],
                   [1.58, -2.69, -2.90, -1.04],
                   [-1.11, -0.66, -0.59, 0.80]]
              ))
          matrix01.setMatrix(0,1,Array<Int64>([2,3]),matrix02)
          var expected_matrix=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 8.8, 8.88],
             [5.25, -2.95, 8.25, -8.95],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
         ))
        @Assert(matrix01.getRowDimension(),expected_matrix.getRowDimension())
        @Assert(matrix01.getColumnDimension(),expected_matrix.getColumnDimension())
        var rows=matrix01.getRowDimension()
        var cols=matrix01.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(expected_matrix.get(i,j)-matrix01.get(i,j))<1e-6,true)
            }
        }
    }
}