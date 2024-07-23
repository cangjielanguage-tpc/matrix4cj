/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package matrix4cj

import std.math.*

/** Cholesky Decomposition.
 * <P>
 * For a symmetric, positive definite matrix A, the Cholesky decomposition
 * is an lower triangular matrix L so that A = L*L'.
 * <P>
 * If the matrix is not symmetric or positive definite, the constructor
 * returns a partial decomposition and sets an internal flag that may
 * be queried by the isSPD() method.
 */
public class CholeskyDecomposition {
    /** Array for internal storage of decomposition*/
    private var L: Array<Array<Float64>>

    /**matrix dimension*/
    private var n: Int64 = 0

    /**Symmetric and positive definite flag*/
    private var isspd: Bool = false

    /** 
     * Cholesky algorithm for symmetric and positive definite matrix.
     * Structure to access L and isspd flag.
     * @param  Arg   Square, symmetric matrix.
     */
    public init(Arg: Matrix) {
        let A: Array<Array<Float64>> = Arg.getArray()
        n = Arg.getRowDimension()
        let array_dim_generated_n: Int64 = n
        L = Array<Array<Float64>>(array_dim_generated_n) {_ => Array<Float64>(array_dim_generated_n) {_ => 0.0}}
        isspd = (Arg.getColumnDimension() == n)
        for (j in 0..n) {
            let Lrowj: Array<Float64> = L[j]
            var d: Float64 = 0.0
            for (k in 0..j) {
                let Lrowk: Array<Float64> = L[k]
                var s = 0.0
                for (i in 0..k) {
                    s += Lrowk[i] * Lrowj[i]
                }
                s = (A[j][k] - s) / L[k][k]
                Lrowj[k] = s
                d = d + s * s
                //TODO 是否需要&& 还是&
                isspd = isspd && (A[k][j] == A[j][k])
            }
            d = A[j][j] - d
            //TODO 是否需要&& 还是&
            isspd = isspd && (d > 0.0)
            L[j][j] = sqrt(max(d, 0.0))
            for (k in j + 1..n) {
                L[j][k] = 0.0
            }
        }
    }

    /** 
     * Is the matrix symmetric and positive definite?
     * @return     true if A is symmetric and positive definite.
     */
    public func isSPD(): Bool {
        return isspd
    }

    /** 
     * Return triangular factor.
     * @return     L
     */
    public func getL(): Matrix {
        return Matrix(L, n, n)
    }

    /** 
     * Solve A*X = B
     * @param  B   A Matrix with as many rows as A and any number of columns.
     * @return     X so that L*L'*X = B
     * @exception  IllegalArgumentException  Matrix row dimensions must agree.
     * @exception  RuntimeException  Matrix is not symmetric positive definite.
     */
    public func solve(B: Matrix): Matrix {
        if (B.getRowDimension() != n) {
            throw IllegalArgumentException("Matrix row dimensions must agree.")
        }
        if (!isspd) {
            throw Exception("Matrix is not symmetric positive definite.")
        }
        let X: Array<Array<Float64>> = B.getArrayCopy()
        let nx: Int64 = B.getColumnDimension()
        for (k in 0..n) {
            for (j in 0..nx) {
                for (i in 0..k) {
                    X[k][j] -= X[i][j] * L[k][i]
                }
                X[k][j] /= L[k][k]
            }
        }
        for (k in (n - 1)..=0 : -1) {
            for (j in 0..nx) {
                for (i in (k + 1)..n) {
                    X[k][j] -= X[i][j] * L[i][k]
                }
                X[k][j] /= L[k][k]
            }
        }
        return Matrix(X, n, nx)
    }
}
