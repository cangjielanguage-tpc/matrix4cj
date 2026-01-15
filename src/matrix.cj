/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package cangjie_tpc::matrix4cj

import std.math.*
import std.random.*

/**
<P>
   The CJ Matrix Class provides the fundamental operations of numerical
   linear algebra.  Various constructors create Matrices from two dimensional
   arrays of double precision floating point numbers.  Various "gets" and
   "sets" provide access to submatrices and matrix elements.  Several methods
   implement basic matrix arithmetic, including matrix addition and
   multiplication, matrix norms, and element-by-element array operations.
   Methods for reading and printing matrices are also included.  All the
   operations in this version of the Matrix Class involve real matrices.
   Complex matrices may be handled in a future version.
<P>
   Five fundamental matrix decompositions, which consist of pairs or triples
   of matrices, permutation vectors, and the like, produce results in five
   decomposition classes.  These decompositions are accessed by the Matrix
   class to compute solutions of simultaneous linear equations, determinants,
   inverses and other matrix functions.  The five decompositions are:
<P><UL>
   <LI>Cholesky Decomposition of symmetric, positive definite matrices.
   <LI>LU Decomposition of rectangular matrices.
   <LI>QR Decomposition of rectangular matrices.
   <LI>Singular Value Decomposition of rectangular matrices.
   <LI>Eigenvalue Decomposition of both symmetric and nonsymmetric square matrices.
</UL>
<DL>
<DT><B>Example of use:</B></DT>
<P>
<DD>Solve a linear system A x = b and compute the residual norm, ||b - A x||.
<P><PRE>
    let vals: Array<Array<Float64>> = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0], [7.0, 8.0, 10.0]]
    let A: Matrix = Matrix(vals)
    let b: Matrix = Matrix.random(3, 1)
    let x: Matrix = A.solve(b)
    let r: Matrix = A.times(x).minus(b)
    let rnorm: Float64 = r.normInf()
</PRE></DD>
</DL>
 */
public class Matrix {
    /** Array for internal storage of elements.
     * @serial internal array storage.
     */
    var A: Array<Array<Float64>>

    /** Row dimensions*/
    var m: Int64 = 0

    /**column dimensions*/
    var n: Int64 = 0

    /**
     * Construct an m-by-n matrix of zeros.
     * @param m    Number of rows.
     * @param n    Number of colums.
     */
    public init(m: Int64, n: Int64) {
        this.m = m
        this.n = n
        A = Array<Array<Float64>>(m) {_ => Array<Float64>(n) {_ => 0.0}}
    }

    /** 
     * Construct an m-by-n constant matrix.
     * @param m    Number of rows.
     * @param n    Number of colums.
     * @param s    Fill the matrix with this scalar value.
     */
    public init(m: Int64, n: Int64, s: Float64) {
        this.m = m
        this.n = n
        A = Array<Array<Float64>>(m) {_ => Array<Float64>(n) {_ => 0.0}}
        var i: Int64 = 0
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = s
            }
        }
    }

    /** 
     * Construct a matrix from a 2-D array of doubles.
     * @param A    Two-dimensional array of doubles.
     * @exception  IllegalArgumentException All rows must have the same length
     * @see        #constructWithCopy
     */
    public init(A: Array<Array<Float64>>) {
        if (A.isEmpty()) {
            throw IllegalArgumentException("cannot create Matrix from empty array")
        }
        m = A.size
        n = A[0].size
        for (i in 0..m) {
            if (A[i].size != n) {
                throw IllegalArgumentException("All rows must have the same length.")
            }
        }
        this.A = A
    }

    /** Construct a matrix quickly without checking arguments.
     * @param A    Two-dimensional array of doubles.
     * @param m    Number of rows.
     * @param n    Number of colums.
     */
    public init(A: Array<Array<Float64>>, m: Int64, n: Int64) {
        this.A = A
        this.m = m
        this.n = n
    }

    /** Construct a matrix from a one-dimensional packed array
     * @param vals One-dimensional array of doubles, packed by columns (ala Fortran).
     * @param m    Number of rows.
     * @exception  IllegalArgumentException Array length must be a multiple of m.
     */
    public init(vals: Array<Float64>, m: Int64) {
        this.m = m
        n = (if (m != 0) {
            vals.size / m
        } else {
            0
        })
        if (m * n != vals.size) {
            throw IllegalArgumentException("Array length must be a multiple of m.")
        }
        let array_dim_generated_m = m
        let array_dim_generated_n = n
        A = Array<Array<Float64>>(array_dim_generated_m) {_ => Array<Float64>(array_dim_generated_n) {_ => 0.0}}
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = vals[i + j * m]
            }
        }
    }

    /** Construct a matrix from a copy of a 2-D array.
     * @param A    Two-dimensional array of doubles.
     * @exception  IllegalArgumentException All rows must have the same length
     */
    public static func constructWithCopy(A: Array<Array<Float64>>): Matrix {
        if (A.isEmpty()) {
            throw IllegalArgumentException("cannot create Matrix from empty array")
        }
        let m = A.size
        let n = A[0].size
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            if (A[i].size != n) {
                throw IllegalArgumentException("All rows must have the same length.")
            }
            for (j in 0..n) {
                C[i][j] = A[i][j]
            }
        }
        return X
    }

    public func copy(): Matrix {
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = A[i][j]
            }
        }
        return X
    }

    /** 
     * Clone the Matrix object.
     */
    public func clone(): Object {
        return this.copy()
    }

    /** Access the internal two-dimensional array.
     * @return     Pointer to the two-dimensional array of matrix elements.
     */
    public func getArray(): Array<Array<Float64>> {
        return A
    }

    /** Copy the internal two-dimensional array.
     * @return     Two-dimensional array copy of matrix elements.
     */
    public func getArrayCopy(): Array<Array<Float64>> {
        let array_dim_generated_m = m
        let array_dim_generated_n = n
        let C = Array<Array<Float64>>(array_dim_generated_m) {_ => Array<Float64>(array_dim_generated_n) {_ => 0.0}}
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = A[i][j]
            }
        }
        return C
    }

    /** Make a one-dimensional column packed copy of the internal array.
     * @return     Matrix elements packed in a one-dimensional array by columns.
     */
    public func getColumnPackedCopy(): Array<Float64> {
        let vals = Array<Float64>(m * n) {_ => 0.0}
        for (i in 0..m) {
            for (j in 0..n) {
                vals[i + j * m] = A[i][j]
            }
        }
        return vals
    }

    /** Make a one-dimensional row packed copy of the internal array.
     * @return     Matrix elements packed in a one-dimensional array by rows.
     */
    public func getRowPackedCopy(): Array<Float64> {
        let vals = Array<Float64>(m * n) {_ => 0.0}
        for (i in 0..m) {
            for (j in 0..n) {
                vals[i * n + j] = A[i][j]
            }
        }
        return vals
    }

    /** Get row dimension.
     * @return     m, the number of rows.
     */
    public func getRowDimension(): Int64 {
        return m
    }

    /** Get column dimension.
     * @return     n, the number of columns.
     */
    public func getColumnDimension(): Int64 {
        return n
    }

    /** Get a single element.
     * @param i    Row index.
     * @param j    Column index.
     * @return     A(i,j)
     * @exception  IndexOutOfBoundsException
     */
    public func get(i: Int64, j: Int64): Float64 {
        return A[i][j]
    }

    /** Get a submatrix.
     * @param i0   Initial row index
     * @param i1   Final row index
     * @param j0   Initial column index
     * @param j1   Final column index
     * @return     A(i0:i1,j0:j1)
     * @exception  IndexOutOfBoundsException Submatrix indices
     */
    public func getMatrix(i0: Int64, i1: Int64, j0: Int64, j1: Int64): Matrix {
        let X = Matrix(i1 - i0 + 1, j1 - j0 + 1)
        let B = X.getArray()
        try {
            for (i in i0..i1 + 1) {
                for (j in j0..j1 + 1) {
                    B[i - i0][j - j0] = A[i][j]
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
        return X
    }

    /** Get a submatrix.
     * @param r    Array of row indices.
     * @param c    Array of column indices.
     * @return     A(r(:),c(:))
     * @exception  IndexOutOfBoundsException Submatrix indices
     */
    public func getMatrix(r: Array<Int64>, c: Array<Int64>): Matrix {
        let X = Matrix(r.size, c.size)
        let B = X.getArray()
        try {
            for (i in 0..r.size) {
                for (j in 0..c.size) {
                    B[i][j] = A[r[i]][c[j]]
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
        return X
    }

    /** Get a submatrix.
     * @param i0   Initial row index
     * @param i1   Final row index
     * @param c    Array of column indices.
     * @return     A(i0:i1,c(:))
     * @exception  IndexOutOfBoundsException Submatrix indices
     */
    public func getMatrix(i0: Int64, i1: Int64, c: Array<Int64>): Matrix {
        let X = Matrix(i1 - i0 + 1, c.size)
        let B = X.getArray()
        try {
            for (i in i0..i1 + 1) {
                for (j in 0..c.size) {
                    B[i - i0][j] = A[i][c[j]]
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
        return X
    }

    /** Get a submatrix.
     * @param r    Array of row indices.
     * @param j0   Initial column index
     * @param j1   Final column index
     * @return     A(r(:),j0:j1)
     * @exception  IndexOutOfBoundsException Submatrix indices
     */
    public func getMatrix(r: Array<Int64>, j0: Int64, j1: Int64): Matrix {
        let X = Matrix(r.size, j1 - j0 + 1)
        let B = X.getArray()
        try {
            for (i in 0..r.size) {
                for (j in j0..j1 + 1) {
                    B[i][j - j0] = A[r[i]][j]
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
        return X
    }

    /** Set a single element.
     * @param i    Row index.
     * @param j    Column index.
     * @param s    A(i,j).
     * @exception  IndexOutOfBoundsException
     */
    public func set(i: Int64, j: Int64, s: Float64): Unit {
        A[i][j] = s
    }

    /** Set a submatrix.
     * @param i0   Initial row index
     * @param i1   Final row index
     * @param j0   Initial column index
     * @param j1   Final column index
     * @param X    A(i0:i1,j0:j1)
     * @exception  IndexOutOfBoundsException Submatrix indices
     */
    public func setMatrix(i0: Int64, i1: Int64, j0: Int64, j1: Int64, X: Matrix): Unit {
        try {
            for (i in i0..i1 + 1) {
                for (j in j0..j1 + 1) {
                    A[i][j] = X.get(i - i0, j - j0)
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
    }

    /** Set a submatrix.
     * @param r    Array of row indices.
     * @param c    Array of column indices.
     * @param X    A(r(:),c(:))
     * @exception  ArrayIndexOutOfBoundsException Submatrix indices
     */
    public func setMatrix(r: Array<Int64>, c: Array<Int64>, X: Matrix): Unit {
        try {
            for (i in 0..r.size) {
                for (j in 0..c.size) {
                    A[r[i]][c[j]] = X.get(i, j)
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
    }

    /** Set a submatrix.
     * @param r    Array of row indices.
     * @param j0   Initial column index
     * @param j1   Final column index
     * @param X    A(r(:),j0:j1)
     * @exception  IndexOutOfBoundsException Submatrix indices
     */
    public func setMatrix(r: Array<Int64>, j0: Int64, j1: Int64, X: Matrix): Unit {
        try {
            for (i in 0..r.size) {
                for (j in j0..j1 + 1) {
                    A[r[i]][j] = X.get(i, j - j0)
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
    }

    /** Set a submatrix.
     * @param i0   Initial row index
     * @param i1   Final row index
     * @param c    Array of column indices.
     * @param X    A(i0:i1,c(:))
     * @exception  IndexOutOfBoundsException Submatrix indices
     */
    public func setMatrix(i0: Int64, i1: Int64, c: Array<Int64>, X: Matrix): Unit {
        try {
            for (i in i0..i1 + 1) {
                for (j in 0..c.size) {
                    A[i][c[j]] = X.get(i - i0, j)
                }
            }
        } catch (e: IndexOutOfBoundsException) {
            throw IndexOutOfBoundsException("Submatrix indices")
        }
    }

    /** Matrix transpose.
     * @return    A'
     */
    public func transpose(): Matrix {
        let X = Matrix(n, m)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[j][i] = A[i][j]
            }
        }
        return X
    }

    /** 
     * One norm
     * @return    maximum column sum.
     */
    public func norm1(): Float64 {
        var f: Float64 = 0.0
        for (j in 0..n) {
            var s: Float64 = 0.0
            for (i in 0..m) {
                s += abs(A[i][j])
            }
            f = max(f, s)
        }
        return f
    }

    /** 
     * Two norm
     * @return    maximum singular value.
     */
    public func norm2(): Float64 {
        return (SingularValueDecomposition(this).norm2())
    }

    /** 
     * Infinity norm
     * @return    maximum row sum.
     */
    public func normInf(): Float64 {
        var f = 0.0
        for (i in 0..m) {
            var s = 0.0
            for (j in 0..n) {
                s += abs(A[i][j])
            }
            f = max(f, s)
        }
        return f
    }

    /** 
     * Frobenius norm
     * @return    sqrt of sum of squares of all elements.
     */
    public func normF(): Float64 {
        var f = 0.0
        for (i in 0..m) {
            for (j in 0..n) {
                f = Maths.hypot(f, A[i][j])
            }
        }
        return f
    }

    /** 
     * Unary minus
     * @return    -A
     */
    public func uminus(): Matrix {
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = -A[i][j]
            }
        }
        return X
    }

    /** 
     * C = A + B
     * @param B    another matrix
     * @return     A + B
     */
    public func plus(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = A[i][j] + B.A[i][j]
            }
        }
        return X
    }

    /** 
     * A = A + B
     * @param B    another matrix
     * @return     A + B
     */
    public func plusEquals(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = A[i][j] + B.A[i][j]
            }
        }
        return this
    }

    /** 
     * C = A - B
     * @param B    another matrix
     * @return     A - B
     */
    public func minus(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = A[i][j] - B.A[i][j]
            }
        }
        return X
    }

    /** 
     * A = A - B
     * @param B    another matrix
     * @return     A - B
     */
    public func minusEquals(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = A[i][j] - B.A[i][j]
            }
        }
        return this
    }

    /** 
     * Element-by-element multiplication, C = A.*B
     * @param B    another matrix
     * @return     A.*B
     */
    public func arrayTimes(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = A[i][j] * B.A[i][j]
            }
        }
        return X
    }

    /** 
     * Element-by-element multiplication in place, A = A.*B
     * @param B    another matrix
     * @return     A.*B
     */
    public func arrayTimesEquals(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = A[i][j] * B.A[i][j]
            }
        }
        return this
    }

    /** 
     * Element-by-element right division, C = A./B
     * @param B    another matrix
     * @return     A./B
     */
    public func arrayRightDivide(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = A[i][j] / B.A[i][j]
            }
        }
        return X
    }

    /** 
     * Element-by-element right division in place, A = A./B
     * @param B    another matrix
     * @return     A./B
     */
    public func arrayRightDivideEquals(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = A[i][j] / B.A[i][j]
            }
        }
        return this
    }

    /** 
     * Element-by-element left division, C = A.\B
     * @param B    another matrix
     * @return     A.\B
     */
    public func arrayLeftDivide(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = B.A[i][j] / A[i][j]
            }
        }
        return X
    }

    /** 
     * Element-by-element left division in place, A = A.\B
     * @param B    another matrix
     * @return     A.\B
     */
    public func arrayLeftDivideEquals(B: Matrix): Matrix {
        checkMatrixDimensions(B)
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = B.A[i][j] / A[i][j]
            }
        }
        return this
    }

    /** 
     * Multiply a matrix by a scalar, C = s*A
     * @param s    scalar
     * @return     s*A
     */
    public func times(s: Float64): Matrix {
        let X = Matrix(m, n)
        let C = X.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                C[i][j] = s * A[i][j]
            }
        }
        return X
    }

    /** 
     * Multiply a matrix by a scalar in place, A = s*A
     * @param s    scalar
     * @return     replace A by s*A
     */
    public func timesEquals(s: Float64): Matrix {
        for (i in 0..m) {
            for (j in 0..n) {
                A[i][j] = s * A[i][j]
            }
        }
        return this
    }

    /** 
     * Linear algebraic matrix multiplication, A * B
     * @param B    another matrix
     * @return     Matrix product, A * B
     * @exception  IllegalArgumentException Matrix inner dimensions must agree.
     */
    public func times(B: Matrix): Matrix {
        if (B.m != n) {
            throw IllegalArgumentException("Matrix inner dimensions must agree.")
        }
        let X = Matrix(m, B.n)
        let C = X.getArray()
        let Bcolj = Array<Float64>(n) {_ => 0.0}
        for (j in 0..B.n) {
            for (k in 0..n) {
                Bcolj[k] = B.A[k][j]
            }
            for (i in 0..m) {
                let Arowi: Array<Float64> = A[i]
                var s: Float64 = 0.0
                for (k in 0..n) {
                    s += Arowi[k] * Bcolj[k]
                }
                C[i][j] = s
            }
        }
        return X
    }

    /** 
     * LU Decomposition
     * @return     LUDecomposition
     * @see LUDecomposition
     */
    public func lu(): LUDecomposition {
        return LUDecomposition(this)
    }

    /** 
     * QR Decomposition
     * @return     QRDecomposition
     * @see QRDecomposition
     */
    public func qr(): QRDecomposition {
        return QRDecomposition(this)
    }

    /** 
     * Cholesky Decomposition
     * @return     CholeskyDecomposition
     * @see CholeskyDecomposition
     */
    public func chol(): CholeskyDecomposition {
        return CholeskyDecomposition(this)
    }

    /** 
     * Singular Value Decomposition
     * @return     SingularValueDecomposition
     * @see SingularValueDecomposition
     */
    public func svd(): SingularValueDecomposition {
        return SingularValueDecomposition(this)
    }

    /** 
     * Eigenvalue Decomposition
     * @return     EigenvalueDecomposition
     * @see EigenvalueDecomposition
     */
    public func eig(): EigenvalueDecomposition {
        return EigenvalueDecomposition(this)
    }

    /** 
     * Solve A*X = B
     * @param B    right hand side
     * @return     solution if A is square, least squares solution otherwise
     */
    public func solve(B: Matrix): Matrix {
        return (if (m == n) {
            (LUDecomposition(this)).solve(B)
        } else {
            (QRDecomposition(this)).solve(B)
        })
    }

    /** 
     * Solve X*A = B, which is also A'*X' = B'
     * @param B    right hand side
     * @return     solution if A is square, least squares solution otherwise.
     */
    public func solveTranspose(B: Matrix): Matrix {
        return transpose().solve(B.transpose())
    }

    /** 
     * Matrix inverse or pseudoinverse
     * @return     inverse(A) if A is square, pseudoinverse otherwise.
     */
    public func inverse(): Matrix {
        return solve(identity(m, m))
    }

    /** 
     * Matrix determinant
     * @return     determinant
     */
    public func det(): Float64 {
        return LUDecomposition(this).det()
    }

    /** 
     * Matrix rank
     * @return     effective numerical rank, obtained from SVD.
     */
    public func rank(): Int64 {
        return SingularValueDecomposition(this).rank()
    }

    /** 
     * Matrix condition (2 norm)
     * @return     ratio of largest to smallest singular value.
     */
    public func cond(): Float64 {
        return SingularValueDecomposition(this).cond()
    }

    /** 
     * Matrix trace.
     * @return     sum of the diagonal elements.
     */
    public func trace(): Float64 {
        var t: Float64 = 0.0
        for (i in 0..min(m, n)) {
            t += A[i][i]
        }
        return t
    }

    /** 
     * Generate matrix with random elements
     * @param m    Number of rows.
     * @param n    Number of colums.
     * @return     An m-by-n matrix with uniformly distributed random elements.
     */
    public static func random(m: Int64, n: Int64): Matrix {
        let A = Matrix(m, n)
        let X = A.getArray()
        for (i in 0..m) {
            for (j in 0..n) {
                X[i][j] = Random().nextFloat64()
            }
        }
        return A
    }

    /** 
     * Generate identity matrix
     * @param m    Number of rows and columns.
     * @param n    Number of colums.
     * @return     An m-by-n matrix with ones on the diagonal and zeros elsewhere.
     */
    public static func identity(m: Int64, n: Int64): Matrix {
        let A = Matrix(m, n)
        let X = A.getArray()
        for (i in 0..min(m, n)) {
            for (j in 0..n) {
                X[i][j] = (if (i == j) {
                    1.0
                } else {
                    0.0
                })
            }
        }
        return A
    }

    private func checkMatrixDimensions(B: Matrix): Unit {
        if (B.m != m || B.n != n) {
            throw IllegalArgumentException("Matrix dimensions must agree.")
        }
    }
}

extend Matrix <: ToString {
    public func toString(): String {
        let sb = StringBuilder()
        for (row in A) {
            for (item in row) {
                sb.append('${item} ')
            }
            sb.append('\n')
        }
        sb.toString()
    }

    /**
     * 转置
     */
    public prop T: Matrix {
        get() {
            transpose()
        }
    }

    /**
     * 求逆
     */
    public prop I: Matrix {
        get() {
            inverse()
        }
    }

    /**
     * 矩阵乘法
     */
    public operator func *(that: Matrix) {
        this.times(that)
    }

    /**
     * 数乘
     */
    public operator func *(s: Float64) {
        this.times(s)
    }
}

public interface MatrixMul {
    operator func *(m: Matrix): Matrix
}

extend Float64 <: MatrixMul {
    public operator func *(m: Matrix): Matrix {
        m * this
    }
}
