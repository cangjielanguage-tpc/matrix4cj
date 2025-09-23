// EXEC: cjc %import-path %L %l %f --test --test
// EXEC: ./main

package matrix4cj.tests.LLT

import std.unittest.*
import std.unittest.testmacro.*
import matrix4cj.*

@Test
func Matrix_ext(): Unit {
    var A: Matrix
    var array: Array<Array<Float64>>
    array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
    A = Matrix(array)
    @Assert(A.T.toString(), A.transpose().toString())
    @Assert(A.I.toString(), A.inverse().toString())
    @Assert((A*A).toString(), (A * (A)).toString())
    @Assert((A*3.0).toString(), (3.0*A).toString())
    @Assert((A*3.0).toString(), (A * (3.0)).toString())
}

@Test
func Matrix_comment(): Unit {
    let vals: Array<Array<Float64>> = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
    let A: Matrix = Matrix(vals)
    let b: Matrix = Matrix.Random(3, 1)
    let x: Matrix = A.solve(b)
    let r: Matrix = A * (x) - (b)
    let rnorm: Float64 = r.normInf()
}
