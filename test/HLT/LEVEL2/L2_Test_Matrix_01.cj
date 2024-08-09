// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestMatrix{
    @TestCase
    func L2_Test_Matrix_arrayLeftDivide_02(): Unit {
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
            matrix01.arrayLeftDivide(matrix02)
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
    func L2_Test_Matrix_arrayLeftDivide_03(): Unit {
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
        try{
            matrix01.arrayLeftDivide(matrix02)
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
    func L2_Test_Matrix_arrayLeftDivideEquals_02(): Unit {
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
            matrix01.arrayLeftDivideEquals(matrix02)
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
    func L2_Test_Matrix_arrayLeftDivideEquals_03(): Unit {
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
        try{
            matrix01.arrayLeftDivideEquals(matrix02)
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
    func L2_Test_Matrix_arrayRightDivide_02(): Unit {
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
            matrix01.arrayRightDivide(matrix02)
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
    func L2_Test_Matrix_arrayRightDivide_03(): Unit {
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
        try{
            matrix01.arrayRightDivide(matrix02)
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
    func L2_Test_Matrix_arrayRightDivideEquals_02(): Unit {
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
            matrix01.arrayRightDivideEquals(matrix02)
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
    func L2_Test_Matrix_arrayRightDivideEquals_03(): Unit {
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
        try{
            matrix01.arrayRightDivideEquals(matrix02)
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
    func L2_Test_Matrix_arrayTimes_02(): Unit {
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
            matrix01.arrayTimes(matrix02)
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
    func L2_Test_Matrix_arrayTimes_03(): Unit {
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
        try{
            matrix01.arrayTimes(matrix02)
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
    func L2_Test_Matrix_arrayTimesEquals_02(): Unit {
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
            matrix01.arrayTimesEquals(matrix02)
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
    func L2_Test_Matrix_arrayTimesEquals_03(): Unit {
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
        try{
            matrix01.arrayTimesEquals(matrix02)
            @Assert(false)
        }catch(e:IllegalArgumentException){
            if(e.toString().contains("Matrix dimensions must agree.")) {
                 @Assert(true)
            }else{
                 @Assert(false)
            }
        }
    }
}