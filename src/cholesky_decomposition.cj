/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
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
    private let L: Matrix

    /**matrix dimension*/
    private let n: Int64

    /**Symmetric and positive definite flag*/
    private var isspd: Bool = false

    /** 
     * Cholesky algorithm for symmetric and positive definite matrix.
     * Structure to access L and isspd flag.
     * @param  Arg   Square, symmetric matrix.
     */
    public init(Arg: Matrix) {
        n = Arg.rowNum
        L = Matrix(n, n)
        isspd = (Arg.colNum == n)
        for (j in 0..n) {
            var d: Float64 = 0.0
            for (k in 0..j) {
                var s = 0.0
                for (i in 0..k) {
                    s += L[k, i] * L[j, i]
                }
                s = (Arg[j, k] - s) / L[k, k]
                L[j, k] = s
                d = d + s * s
                isspd = isspd && (Arg[k, j] == Arg[j, k])
            }
            d = Arg[j, j] - d
            isspd = isspd && (d > 0.0)
            L[j, j] = sqrt(Float64.max(d, 0.0))
            for (k in j + 1..n) {
                L[j, k] = 0.0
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
        return L
    }

    /** 
     * Solve A*X = B
     * @param  B   A Matrix with as many rows as A and any number of columns.
     * @return     X so that L*L'*X = B
     * @exception  IllegalArgumentException  Matrix row dimensions must agree.
     * @exception  RuntimeException  Matrix is not symmetric positive definite.
     */
    public func solve(B: Matrix): Matrix {
        if (B.rowNum != n) {
            throw IllegalArgumentException("Matrix row dimensions must agree.")
        }
        if (!isspd) {
            throw Matrix4cjException("Matrix is not symmetric positive definite.")
        }
        let X: Matrix = B.clone()
        let nx: Int64 = B.colNum
        for (k in 0..n) {
            for (j in 0..nx) {
                for (i in 0..k) {
                    X[k, j] -= X[i, j] * L[k, i]
                }
                X[k, j] /= L[k, k]
            }
        }
        for (k in (n - 1)..=0 : -1) {
            for (j in 0..nx) {
                for (i in (k + 1)..n) {
                    X[k, j] -= X[i, j] * L[i, k]
                }
                X[k, j] /= L[k, k]
            }
        }
        return X
    }
}
