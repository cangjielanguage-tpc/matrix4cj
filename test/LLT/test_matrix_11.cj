// EXEC: cjc %import-path %L %l %f --test
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import cangjie_tpc::matrix4cj.*

@Test
func Matrix_ext(): Unit {
    var A: Matrix
    var array: Array<Array<Float64>>
    array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
    A = Matrix(array)
    @Assert(A.T.toString(), A.transpose().toString())
    @Assert(A.I.toString(), A.inverse().toString())
    @Assert((A*A).toString(), A.times(A).toString())
    @Assert((A*3.0).toString(), (3.0*A).toString())
    @Assert((A*3.0).toString(), A.times(3.0).toString())
}

@Test
func Matrix_comment(): Unit {
    let vals: Array<Array<Float64>> = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
    let A: Matrix = Matrix(vals)
    let b: Matrix = Matrix.random(3, 1)
    let x: Matrix = A.solve(b)
    let r: Matrix = A.times(x).minus(b)
    let rnorm: Float64 = r.normInf()
}
