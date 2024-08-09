// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import matrix4cj.*
import std.math.*

@Test
public class TestQR{
    @TestCase
    func L2_Test_QR_solve_05(): Unit {
        var A_Matrix=Matrix(Array<Array<Float64>>(
            [[1.0, 3.0, 0.0],
             [2.0, 3.0, 0.0],
             [2.0, 3.0, 0.0]]
                               ))
        var A_Matrix_QR=A_Matrix.qr()
        var B_Matrix=Matrix(Array<Array<Float64>>(
            [[ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0],
             [ 0.0, 0.0, 0.0, 0.0]]
                                                    ))
        try{
            A_Matrix_QR.solve(B_Matrix)
            @Assert(false)
        }catch(e:Matrix4cjException){
            if(e.toString().contains("Matrix is rank deficient.")) {
                @Assert(true)
            }else{
                @Assert(false)
            }
        }
    }
}