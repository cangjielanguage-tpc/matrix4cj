// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestSingularValueDecomposition{
    @TestCase
    func L0_Test_SingularValueDecomposition_cond_01(): Unit { 
        var A_Matrix=Matrix(Array<Array<Float64>>(
                                                    [[1.0, 2.0, 3.0],
                                                    [4.0, 5.0, 6.0]]))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_cond=A_Matrix_SVD.cond()
        @Assert(A_Matrix_SVD_cond-12.302245504069207<1e-6,true)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_cond_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                                                    ))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_cond=A_Matrix_SVD.cond()
        @Assert(A_Matrix_SVD_cond-1.0<1e-6,true)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_cond_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                                                    ))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_cond=A_Matrix_SVD.cond()
        @Assert(A_Matrix_SVD_cond.isNaN(),true)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_getDiagonalValues_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
                                                    [[1.0, 2.0, 3.0],
                                                    [4.0, 5.0, 6.0]]))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_DV=A_Matrix_SVD.getDiagonalValues()
        var Expected_A_Matrix_EVD_S=Matrix(Array<Array<Float64>>(
            [[9.508032, 0.0, 0.0],
             [0.0, 0.772870, 0.0],
             [0.0, 0.0, 0.0]]))
        @Assert(A_Matrix_SVD_DV.getRowDimension(),Expected_A_Matrix_EVD_S.getRowDimension())
        @Assert(A_Matrix_SVD_DV.getColumnDimension(),Expected_A_Matrix_EVD_S.getColumnDimension())
        var rows=A_Matrix_SVD_DV.getRowDimension()
        var cols=A_Matrix_SVD_DV.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(A_Matrix_SVD_DV.get(i,j)-Expected_A_Matrix_EVD_S.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_getSingularValues_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
                                                    [[1.0, 2.0, 3.0],
                                                    [4.0, 5.0, 6.0]]))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_SingularValues=A_Matrix_SVD.getSingularValues()

        var expected_A_Matrix_SVD_SingularValues=Array<Float64>([9.508032000695724,0.772869635673484,0.0])
        for (i in 0..A_Matrix_SVD_SingularValues.size){
            @Assert(A_Matrix_SVD_SingularValues[i]-expected_A_Matrix_SVD_SingularValues[i]<1e-6,true)
        }
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_getU_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
                                                    [[1.0, 2.0, 3.0],
                                                    [4.0, 5.0, 6.0]]))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_U=A_Matrix_SVD.getU()
        var Expected_A_Matrix_EVD_U=Matrix(Array<Array<Float64>>(
            [[-0.386318, -0.922366],
             [-0.922366, 0.386318]]))
        var rows=A_Matrix_SVD_U.getRowDimension()
        var cols=A_Matrix_SVD_U.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                if(j>1){
                    try{
                         A_Matrix_SVD_U.get(i,j)
                         @Assert(false)
                    }catch(e:IndexOutOfBoundsException) {
                         @Assert(true)
                    }
                }else{
                    @Assert(abs(A_Matrix_SVD_U.get(i,j)-Expected_A_Matrix_EVD_U.get(i,j))<1e-6,true)
                }

            }
        }
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_getV_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
                                                    [[1.0, 2.0, 3.0],
                                                    [4.0, 5.0, 6.0]]))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_V=A_Matrix_SVD.getV()
        var Expected_A_Matrix_EVD_V=Matrix(Array<Array<Float64>>(
                                                                   [[-0.428667,0.805964,0.408248],
                                                                   [-0.570682, -0.239768, -0.125874],
                                                                   [-0.706025, -0.748512, 0.736375]]
                                                                 ))
        @Assert(A_Matrix_SVD_V.getRowDimension(),Expected_A_Matrix_EVD_V.getRowDimension())
        @Assert(A_Matrix_SVD_V.getColumnDimension(),Expected_A_Matrix_EVD_V.getColumnDimension())
        var rows=A_Matrix_SVD_V.getRowDimension()
        var cols=A_Matrix_SVD_V.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(A_Matrix_SVD_V.get(i,j)-Expected_A_Matrix_EVD_V.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_norm2_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
                                                    [[1.0, 2.0, 3.0],
                                                    [4.0, 5.0, 6.0]]))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_norm=A_Matrix_SVD.norm2()
        @Assert(A_Matrix_SVD_norm-9.508032000695724<1e-6,true)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_norm2_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                                                    ))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_norm=A_Matrix_SVD.norm2()
        @Assert(A_Matrix_SVD_norm-1.0<1e-6,true)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_norm2_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                                                    ))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_norm=A_Matrix_SVD.norm2()
        @Assert(A_Matrix_SVD_norm,0.0)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_rank_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
                                                    [[1.0, 2.0, 3.0],
                                                    [4.0, 5.0, 6.0]]
                                                    ))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_rank=A_Matrix_SVD.rank()
        @Assert(A_Matrix_SVD_rank,2)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_rank_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                                                    ))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_rank=A_Matrix_SVD.rank()
        @Assert(A_Matrix_SVD_rank,4)
    }
    @TestCase
    func L0_Test_SingularValueDecomposition_rank_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                                                    ))
        var A_Matrix_SVD=SingularValueDecomposition(A_Matrix)
        var A_Matrix_SVD_rank=A_Matrix_SVD.rank()
        @Assert(A_Matrix_SVD_rank,0)
    }
}