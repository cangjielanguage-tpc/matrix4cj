// 3rd_party_lib:matrix4cj/target/matrix4cj
// 3rd_party_lib_ohos:matrix4cj/target/aarch64-linux-ohos/matrix4cj

import cangjie_tpc::matrix4cj.*
import std.math.*

@Test
public class TestMaths{
    @TestCase
    func L1_Test_Maths_hypot_01(): Unit {
        var re=Maths.hypot(Float64(4.345334),Float64(55555.232122))
        var exp_re=sqrt(pow(Float64(4.345334),2)+pow(Float64(55555.232122),2))
        @Assert(re,exp_re)
    }
}