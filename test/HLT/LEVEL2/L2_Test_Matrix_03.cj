// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestMatrix{
    @TestCase
    func L2_Test_Matrix_minus_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66]]
        ))
        try{
            matrix01.minus(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Matrix dimensions must agree.")) {
                 @Assert(true)
            }else{
                 @Assert(false)
            }
        }
    }
    @TestCase
    func L2_Test_Matrix_minusEquals_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66]]
        ))
        try{
            matrix01.minusEquals(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Matrix dimensions must agree.")) {
                 @Assert(true)
            }else{
                 @Assert(false)
            }
        }
    }
    @TestCase
    func L2_Test_Matrix_plus_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66]]
        ))
        try{
            matrix01.plus(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Matrix dimensions must agree.")) {
                 @Assert(true)
            }else{
                 @Assert(false)
            }
        }
    }
    @TestCase
    func L2_Test_Matrix_plusEquals_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66]]
        ))
        try{
            matrix01.plusEquals(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Matrix dimensions must agree.")) {
                 @Assert(true)
            }else{
                 @Assert(false)
            }
        }
    }
    @TestCase
    func L2_Test_Matrix_random_03(): Unit {
        var rows=-1
        var cols=3
        try{
            Matrix.random(rows,cols)
            @Assert(false)
        }catch(e:NegativeArraySizeException){
            @Assert(true)
        }
    }
    @TestCase
    func L2_Test_Matrix_random_04(): Unit {
        var rows=1
        var cols=-1
        try{
            Matrix.random(rows,cols)
            @Assert(false)
        }catch(e:NegativeArraySizeException){
            @Assert(true)
        }
    }
     @TestCase
     func L2_Test_Matrix_set_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
          try{
              matrix01.set(-1,2,66.66)
              @Assert(false)
          }catch(e:IndexOutOfBoundsException){
              @Assert(true)
          }
     }
     @TestCase
     func L2_Test_Matrix_set_03(): Unit {
            var matrix01=Matrix(Array<Array<Float64>>(
                 [[1.80,  2.88, 2.05, -0.89],
                 [5.25, -2.95, -0.95, -3.80],
                 [1.58, -2.69, -2.90, -1.04],
                 [-1.11, -0.66, -0.59, 0.80]]
            ))
          try{
              matrix01.set(1,4,66.66)
              @Assert(false)
          }catch(e:IndexOutOfBoundsException){
              @Assert(true)
          }
     }
    @TestCase
    func L2_Test_Matrix_setMatrix02_03(): Unit {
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
          try{
               matrix01.setMatrix(Array<Int64>([0,1]),Array<Int64>([2,4]),matrix02)
               @Assert(false)
          }catch(e:IndexOutOfBoundsException) {
               @Assert(true)
          }
    }
    @TestCase
    func L2_Test_Matrix_setMatrix04_01(): Unit {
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
         try{
             matrix01.setMatrix(0,2,Array<Int64>([2,0]),matrix02)
             @Assert(false)
         }catch(e:IndexOutOfBoundsException){
             if(e.toString().contains("Submatrix indices")) {
                 @Assert(true)
             }else{
                 @Assert(false)
             }
         }
    }
    @TestCase
    func L2_Test_Matrix_solve_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
                       [[1.80,  2.88, 2.05, -0.89],
                       [5.25, -2.95, -0.95, -3.80],
                       [1.58, -2.69, -2.90, -1.04],
                       [-1.11, -0.66, -0.59, 0.80]]
                  ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66]]
        ))
        try{
            matrix01.solve(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException) {
            if(e.toString().contains("Matrix row dimensions must agree")) {
                @Assert(true)
            }else{
                @Assert(false)
            }
        }
    }
    @TestCase
    func L2_Test_Matrix_solveTranspose_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
                       [[1.80,  2.88, 2.05, -0.89],
                       [5.25, -2.95, -0.95, -3.80],
                       [1.58, -2.69, -2.90, -1.04],
                       [-1.11, -0.66, -0.59, 0.80]]
                  ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66]]
        ))
        try{
            matrix01.solveTranspose(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException) {
            if(e.toString().contains("Matrix row dimensions must agree")) {
                @Assert(true)
            }else{
                @Assert(false)
            }
        }
    }
    @TestCase
    func L2_Test_Matrix_times02_02(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
        var matrix02=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88],
             [-1.11, -0.66]]
        ))
        try{
            matrix01.times(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Matrix inner dimensions must agree")){
                @Assert(true)
            }else{
                @Assert(false)
            }
        }

    }
}