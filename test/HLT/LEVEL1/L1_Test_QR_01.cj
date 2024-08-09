// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestQR{
    @TestCase
    func L0_Test_QR_Function_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 3.0],
             [2.0, 3.0, 2.0],
             [2.0, 3.0, 3.0],
             [1.0, 3.0, 2.0]]
                               ))
        var A_Matrix_QR=QRDecomposition(A_Matrix)
        var A_Matrix_QR_Q=A_Matrix_QR.getQ()
        var A_Matrix_QR_R=A_Matrix_QR.getR()
        var QR=A_Matrix_QR_Q.times(A_Matrix_QR_R)
        @Assert(QR.getRowDimension(),A_Matrix.getRowDimension())
        @Assert(QR.getColumnDimension(),A_Matrix.getColumnDimension())
        var rows=QR.getRowDimension()
        var cols=QR.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(QR.get(i,j)-A_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_Function_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 3.0],
             [2.0, 3.0, 2.0],
             [2.0, 3.0, 3.0],
             [1.0, 3.0, 2.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var A_Matrix_QR_Q=A_Matrix_QR.getQ()
        var A_Matrix_QR_R=A_Matrix_QR.getR()
        var QR=A_Matrix_QR_Q.times(A_Matrix_QR_R)
        @Assert(QR.getRowDimension(),A_Matrix.getRowDimension())
        @Assert(QR.getColumnDimension(),A_Matrix.getColumnDimension())
        var rows=QR.getRowDimension()
        var cols=QR.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(QR.get(i,j)-A_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getH_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 0.0],
             [2.0, 3.0, 0.0],
             [2.0, 3.0, 0.0]]
                               ))
        var A_Matrix_QR=QRDecomposition(A_Matrix)
        var A_Matrix_QR_H=A_Matrix_QR.getH()
        var expected_H=Matrix(Array<Array<Float64>>(
            [[1.3333333333333333, 0.0, 0.0],
             [0.6666666666666666, 1.7071067811865475,0.0],
             [0.6666666666666666, 0.7071067811865475, 0.0]]
        ))
        var rows=A_Matrix_QR_H.getRowDimension();
        var cols=A_Matrix_QR_H.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_H.get(i,j)-expected_H.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getH_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                               ))
        var A_Matrix_QR=QRDecomposition(A_Matrix)
        var A_Matrix_QR_H=A_Matrix_QR.getH()
        var expected_H=Matrix(Array<Array<Float64>>(
            [[ 2.0, 0.0, 0.0, 0.0],
             [ 0.0, 2.0, 0.0, 0.0],
             [ 0.0, 0.0, 2.0, 0.0],
             [ 0.0, 0.0, 0.0, 2.0]]
        ))
        var rows=A_Matrix_QR_H.getRowDimension();
        var cols=A_Matrix_QR_H.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_H.get(i,j)-expected_H.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getH_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                               ))
        var A_Matrix_QR=QRDecomposition(A_Matrix)
        var A_Matrix_QR_H=A_Matrix_QR.getH()
        var rows=A_Matrix_QR_H.getRowDimension();
        var cols=A_Matrix_QR_H.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_H.get(i,j)-A_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getQ_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 3.0],
             [2.0, 3.0, 2.0],
             [2.0, 3.0, 3.0],
             [1.0, 3.0, 2.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var A_Matrix_QR_Q=A_Matrix_QR.getQ()
        var expected_Q=Matrix(Array<Array<Float64>>(
            [[-0.316227766016838, 0.6324555320336755, -0.5000000000000001],
             [-0.6324555320336759, -0.31622776601683794,0.49999999999999967],
             [-0.6324555320336759, -0.31622776601683794, -0.49999999999999967],
             [-0.31622776601683794, 0.6324555320336759, 0.5000000000000002]]
        ))
        var rows=A_Matrix_QR_Q.getRowDimension();
        var cols=A_Matrix_QR_Q.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_Q.get(i,j)-expected_Q.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getQ_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var A_Matrix_QR_Q=A_Matrix_QR.getQ()
        var expected_Q=Matrix(Array<Array<Float64>>(
            [[ -1.0, 0.0, 0.0, 0.0],
             [ 0.0, -1.0, 0.0, 0.0],
             [ 0.0, 0.0, -1.0, 0.0],
             [ 0.0, 0.0, 0.0, -1.0]]
        ))
        var rows=A_Matrix_QR_Q.getRowDimension();
        var cols=A_Matrix_QR_Q.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_Q.get(i,j)-expected_Q.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getQ_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var A_Matrix_QR_Q=A_Matrix_QR.getQ()
        var expected_Q=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
        ))
        var rows=A_Matrix_QR_Q.getRowDimension();
        var cols=A_Matrix_QR_Q.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_Q.get(i,j)-expected_Q.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getR_04(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 3.0],
             [2.0, 3.0, 2.0],
             [2.0, 3.0, 3.0],
             [1.0, 3.0, 2.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var A_Matrix_QR_R=A_Matrix_QR.getR()
        var expected_R=Matrix(Array<Array<Float64>>(
            [[-3.1622776601683795, -5.692099788303082, -4.743416490252569],
             [0.0, 1.8973665961010275,1.5811388300841887],
             [0.0, 0.0, -0.9999999999999998]]
        ))
        var rows=A_Matrix_QR_R.getRowDimension();
        var cols=A_Matrix_QR_R.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_R.get(i,j)-expected_R.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getR_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var A_Matrix_QR_R=A_Matrix_QR.getR()
        var expected_R=Matrix(Array<Array<Float64>>(
            [[ -1.0, 0.0, 0.0, 0.0],
             [ 0.0, -1.0, 0.0, 0.0],
             [ 0.0, 0.0, -1.0, 0.0],
             [ 0.0, 0.0, 0.0, -1.0]]
        ))
        var rows=A_Matrix_QR_R.getRowDimension();
        var cols=A_Matrix_QR_R.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_R.get(i,j)-expected_R.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_getR_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var A_Matrix_QR_R=A_Matrix_QR.getR()
        var expected_R=Matrix(Array<Array<Float64>>(
            [[ -0.0, 0.0, 0.0, 0.0],
             [ 0.0, -0.0, 0.0, 0.0],
             [ 0.0, 0.0, -0.0, 0.0],
             [ 0.0, 0.0, 0.0, -0.0]]
        ))
        var rows=A_Matrix_QR_R.getRowDimension();
        var cols=A_Matrix_QR_R.getColumnDimension();
        for(i in 0..rows){
            for(j in 0..cols){
                @Assert(abs(A_Matrix_QR_R.get(i,j)-expected_R.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_isFullRank_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 3.0],
             [2.0, 3.0, 2.0],
             [2.0, 3.0, 3.0]]
                               ))
        var A_Matrix_QR=QRDecomposition(A_Matrix)
        @Assert(A_Matrix_QR.isFullRank(),true)
    }
    @TestCase
    func L0_Test_QR_isFullRank_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 0.0],
             [2.0, 3.0, 0.0],
             [2.0, 3.0, 0.0]]
                               ))
        var A_Matrix_QR=QRDecomposition(A_Matrix)
        @Assert(A_Matrix_QR.isFullRank(),false)
    }
    @TestCase
    func L0_Test_QR_solve_01(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[2.0, 5.0, 8.0, 7.0],
             [5.0, 2.0, 2.0, 8.0],
             [7.0, 5.0, 6.0, 6.0],
             [5.0, 4.0, 4.0, 8.0]]
                               ))
        var A_Matrix_QR=QRDecomposition(A_Matrix)
        var B_Matrix=Matrix(Array<Array<Float64>>(
                                 [[9.0, 3.0, 1.0, 5.0],
                                 [3.0, 7.0, 5.0, 1.0],
                                 [1.0, 5.0, 9.0, 2.0],
                                 [5.0, 1.0, 2.0, 6.0]]
                                                    ))
        var X_Solve=A_Matrix_QR.solve(B_Matrix)
        var expected_X_Solve=Matrix(Array<Array<Float64>>(
            [[ -1.4329896907216493,1.989690721649481, 2.4742268041237105, -1.5257731958762868],
             [ 1.092783505154639, -6.783505154639162, -3.9587628865979325, 5.041237113402055],
             [ -0.09278350515463937,3.7835051546391685,2.4587628865979347,-2.541237113402058],
             [ 1.0206185567010313, 0.3814432989690705, -0.5463917525773205, 0.45360824742268135]]
        ))
        @Assert(X_Solve.getRowDimension(),expected_X_Solve.getRowDimension())
        @Assert(X_Solve.getColumnDimension(),expected_X_Solve.getColumnDimension())
        var rows=expected_X_Solve.getRowDimension()
        var cols=expected_X_Solve.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(X_Solve.get(i,j)-expected_X_Solve.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_solve_02(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[9.0, 3.0, 1.0, 5.0],
            [3.0, 7.0, 5.0, 1.0],
            [1.0, 5.0, 9.0, 2.0],
            [5.0, 1.0, 2.0, 6.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var B_Matrix=Matrix(Array<Array<Float64>>(
                                 [[2.0, 5.0, 8.0, 7.0],
                                  [5.0, 2.0, 2.0, 8.0],
                                  [7.0, 5.0, 6.0, 6.0],
                                  [5.0, 4.0, 4.0, 8.0]]
                                                    ))
        var X_Solve=A_Matrix_QR.solve(B_Matrix)
        var expected_X_Solve=Matrix(Array<Array<Float64>>(
            [[ -0.7536443148688045, 0.7361516034985419, 1.7871720116618073, -0.7040816326530616],
             [0.733236151603498, -0.6137026239067049, -1.379008746355684, 1.561224489795918],
             [0.16909620991253688, 0.8425655976676382, 1.4752186588921277, -0.5306122448979589],
             [1.282798833819242, -0.1253644314868802, -1.084548104956268, 1.836734693877551]]
        ))
        @Assert(X_Solve.getRowDimension(),expected_X_Solve.getRowDimension())
        @Assert(X_Solve.getColumnDimension(),expected_X_Solve.getColumnDimension())
        var rows=X_Solve.getRowDimension()
        var cols=X_Solve.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(X_Solve.get(i,j)-expected_X_Solve.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_solve_03(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[9.0, 3.0, 1.0, 5.0],
            [3.0, 7.0, 5.0, 1.0],
            [1.0, 5.0, 9.0, 2.0],
            [5.0, 1.0, 2.0, 6.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var B_Matrix=Matrix(Array<Array<Float64>>(
            [[ 1.0, 0.0, 0.0, 0.0],
             [ 0.0, 1.0, 0.0, 0.0],
             [ 0.0, 0.0, 1.0, 0.0],
             [ 0.0, 0.0, 0.0, 1.0]]
                                                    ))
        var X_Solve=A_Matrix_QR.solve(B_Matrix)
        var expected_X_Solve=Matrix(Array<Array<Float64>>(
            [[ 0.3075801749271137, -0.18513119533527703, 0.12827988338192417, -0.26822157434402333],
             [-0.1851311953352769, 0.3483965014577259, -0.2099125364431485,0.16618075801749263],
             [0.12827988338192414,-0.20991253644314864, 0.2478134110787171, -0.15451895043731775],
             [-0.26822157434402333, 0.16618075801749277,-0.15451895043731775, 0.4139941690962099]]
        ))
        @Assert(X_Solve.getRowDimension(),expected_X_Solve.getRowDimension())
        @Assert(X_Solve.getColumnDimension(),expected_X_Solve.getColumnDimension())
        var rows=X_Solve.getRowDimension()
        var cols=X_Solve.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(X_Solve.get(i,j)-expected_X_Solve.get(i,j))<1e-6,true)
            }
        }
    }
    @TestCase
    func L0_Test_QR_solve_04(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[9.0, 3.0, 1.0, 5.0],
            [3.0, 7.0, 5.0, 1.0],
            [1.0, 5.0, 9.0, 2.0],
            [5.0, 1.0, 2.0, 6.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var B_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                                                    ))
        var X_Solve=A_Matrix_QR.solve(B_Matrix)
        @Assert(X_Solve.getRowDimension(),B_Matrix.getRowDimension())
        @Assert(X_Solve.getColumnDimension(),B_Matrix.getColumnDimension())
        var rows=X_Solve.getRowDimension()
        var cols=X_Solve.getColumnDimension()
        for(i in 0..rows){
            for (j in 0..cols){
                @Assert(abs(X_Solve.get(i,j)-B_Matrix.get(i,j))<1e-6,true)
            }
        }
    }
}