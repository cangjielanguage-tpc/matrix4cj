// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestMatrix{
    @TestCase
    func L0_Test_Matrix_get_03(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
         @Assert(matrix01.get(0,0),1.80)
         @Assert(matrix01.get(3,3),0.80)
    }
    @TestCase
    func L0_Test_Matrix_Init01_01(): Unit {
        var rows=4
        var cols=5
        var matrix01=Matrix(rows,cols)
        @Assert(matrix01.getRowDimension(),rows)
        @Assert(matrix01.getColumnDimension(),cols)
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(matrix01.get(i,j),0.0)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_Init02_01(): Unit {
        var rows=4
        var cols=5
        var matrix01=Matrix(rows,cols,8.88)
        @Assert(matrix01.getRowDimension(),rows)
        @Assert(matrix01.getColumnDimension(),cols)
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(matrix01.get(i,j),8.88)
            }
        }
    }
    @TestCase
    func L0_Test_Matrix_Init03_02(): Unit {
        var array=Array<Array<Float64>>([[1.0],[2.0],[3.0]])
        var matrix01=Matrix(array)
        @Assert(matrix01.getRowDimension(),3)
        @Assert(matrix01.getColumnDimension(),1)
    }
    @TestCase
    func L0_Test_Matrix_Init04_01(): Unit {
        var array=Array<Array<Float64>>([[1.0],[2.0],[3.0]])
        var matrix01=Matrix(array,2,1)
        @Assert(matrix01.getRowDimension(),2)
        @Assert(matrix01.getColumnDimension(),1)
        @Assert(matrix01.get(0,0),1.0)
        @Assert(matrix01.get(1,0),2.0)
        @Assert(matrix01.get(2,0),3.0)
    }
    @TestCase
    func L0_Test_Matrix_Init05_01(): Unit {
        var array=Array<Float64>([1.0,2.0,3.0])
        var matrix01=Matrix(array,3)
        @Assert(matrix01.getRowDimension(),3)
        @Assert(matrix01.getColumnDimension(),1)
        @Assert(matrix01.get(0,0),1.0)
        @Assert(matrix01.get(1,0),2.0)
        @Assert(matrix01.get(2,0),3.0)
    }
    @TestCase
    func L0_Test_Matrix_Init05_02(): Unit {
        var array=Array<Float64>([1.0,2.0,3.0])
        var matrix01=Matrix(array,1)
        @Assert(matrix01.getRowDimension(),1)
        @Assert(matrix01.getColumnDimension(),3)
        @Assert(matrix01.get(0,0),1.0)
        @Assert(matrix01.get(0,1),2.0)
        @Assert(matrix01.get(0,2),3.0)
    }
    @TestCase
    func L0_Test_Matrix_set_01(): Unit {
        var matrix01=Matrix(Array<Array<Float64>>(
             [[1.80,  2.88, 2.05, -0.89],
             [5.25, -2.95, -0.95, -3.80],
             [1.58, -2.69, -2.90, -1.04],
             [-1.11, -0.66, -0.59, 0.80]]
        ))
         matrix01.set(0,2,66.66)
         @Assert(matrix01.get(0,2),66.66)
    }
}