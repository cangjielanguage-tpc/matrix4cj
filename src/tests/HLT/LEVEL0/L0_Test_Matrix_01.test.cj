package matrix4cj.tests.HLT.LEVEL0

import matrix4cj.*
import std.unittest.*
import std.unittest.testmacro.*

@Test
public class MatrixTests {
    @TestCase
    func L0_Test_Matrix_Init01_01(): Unit {
        var rows = 4
        var cols = 5
        var matrix01 = Matrix(rows, cols, value: 8.88)
        @Expect(matrix01.rowNum,rows)
        @Expect(matrix01.colNum,cols)
        for (i in 0..rows) {
            for (j in 0..cols) {
                @Expect(matrix01[i, j], 8.88)
            }
        }
    }

    @TestCase
    func L0_Test_Matrix_Init02_01(): Unit {
        var array = [[1.0], [2.0], [3.0]]
        var matrix01 = Matrix(array)
        array[0][0] = 10.0
        @Expect(matrix01.rowNum,3)
        @Expect(matrix01.colNum,1)
        @Expect(matrix01[0, 0], 1.0)
    }

    @TestCase
    func L0_Test_Matrix_Init02_02(): Unit {
        var array = [[1.0], [2.0], [3.0]]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        array[0][0] = 10.0
        @Expect(matrix01.rowNum,1)
        @Expect(matrix01.colNum,3)
        @Expect(matrix01[0, 0], 1.0)
    }
    
    @TestCase
    func L0_Test_Matrix_Init03_01(): Unit {
        var array: Array<Float64> = [1.0, 2.0, 3.0]
        var matrix01 = Matrix(array,rowNum: 3)
        array[0] = 10.0
        @Expect(matrix01.rowNum,3)
        @Expect(matrix01.colNum,1)
        @Expect(matrix01.get(0,0),1.0)
        @Expect(matrix01.get(1,0),2.0)
        @Expect(matrix01.get(2,0),3.0)
    }

    @TestCase
    func L0_Test_Matrix_Init03_02(): Unit {
        var array: Array<Float64> = [1.0, 2.0, 3.0]
        @ExpectThrows[IllegalArgumentException](Matrix(array,rowNum: 3, colNum: 2))
    }

    @TestCase
    func L0_Test_Matrix_Init03_03(): Unit {
        var array: Array<Float64> = [1.0, 2.0, 3.0]
        var matrix01 = Matrix(array,rowNum: 3, order: StorageOrder.ColumnMajor)
        array[0] = 10.0
        @Expect(matrix01.rowNum,3)
        @Expect(matrix01.colNum,1)
        @Expect(matrix01.get(0,0),1.0)
        @Expect(matrix01.get(1,0),2.0)
        @Expect(matrix01.get(2,0),3.0)
    }

    @TestCase
    func L0_Test_Matrix_Init04_01(): Unit {
        var array = [[1.0], [2.0], [3.0]]
        var matrix01 = Matrix(array)

        var matrix02 = Matrix(matrix01)
        @Expect(matrix02, matrix01)

        matrix02[0, 0] = 10.0
        @Expect(matrix01[0, 0], 1.0)
    }

    @TestCase
    func L0_Test_Matrix_getOneDimensionalArray01_01(): Unit {
        var array = [[1.0, 2.0, 3.0], [4.0, 5.0, 6.0]]
        var array2 = [1.0, 4.0, 2.0, 5.0, 3.0, 6.0]
        var matrix01 = Matrix(array)
        var oneDimensionalArray = matrix01.getOneDimensionalArray()
        var colMajorOneDimensionalArray = matrix01.getOneDimensionalArray(order: StorageOrder.ColumnMajor)
        @Expect(oneDimensionalArray, array.flatten())
        @Expect(colMajorOneDimensionalArray, array2)
    }

    @TestCase
    func L0_Test_Matrix_EQ_01(): Unit {
        var matrix01 = Matrix(
            [
                [1.80, 2.88, 2.05, -0.89],
                [5.25, -2.95, -0.95, -3.80],
                [1.58, -2.69, -2.90, -1.04],
                [-1.11, -0.66, -0.59, 0.80]
            ]
        )
        var matrix02 = Matrix(
            [
                [1.80, 2.88, 2.05, -0.89],
                [5.25, -2.95, -0.95, -3.80],
                [1.58, -2.69, -2.90, -1.04],
                [-1.11, -0.66, -0.59, 0.80]
            ]
        )
        @Expect(matrix01, matrix02)
    }

    @TestCase
    func L0_Test_Matrix_EQ_02(): Unit {
        var matrix01 = Matrix(
            [
                [1.80, 2.88, 2.05, -0.89],
                [5.25, -2.95, -0.95, -3.80],
                [1.58, -2.69, -2.90, -1.04],
                [-1.11, -0.66, -0.59, 0.80]
            ]
        )
        var matrix02 = Matrix(
            [
                [1.80, 2.88, 2.05, -0.89],
                [5.25, -2.95, -0.95, -3.80],
                [1.58, -2.69, -2.90, -1.04],
                [-1.11, -0.66, -0.59, 1.0]
            ]
        )
        @Expect(matrix01 != matrix02, true)
    }

    @TestCase
    func L0_Test_Matrix_set_01(): Unit {
        var matrix01 = Matrix(
            [
                [1.80, 2.88, 2.05, -0.89],
                [5.25, -2.95, -0.95, -3.80],
                [1.58, -2.69, -2.90, -1.04],
                [-1.11, -0.66, -0.59, 0.80]
            ]
        )
        matrix01.set(0, 2, 66.66)
        @Expect(matrix01.get(0,2),66.66)
    }

    @TestCase
    func L0_Test_Matrix_get_01(): Unit {
        var matrix01 = Matrix(
            [
                [1.80, 2.88, 2.05, -0.89],
                [5.25, -2.95, -0.95, -3.80],
                [1.58, -2.69, -2.90, -1.04],
                [-1.11, -0.66, -0.59, 0.80]
            ]
        )
        @Expect(matrix01[0, 2], 2.05)
        @Expect(matrix01[3, 3], 0.80)
    }

    @TestCase
    func L0_Test_Matrix_Slice01_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        var slice = matrix01[1, 1..matrix01.colNum]
        @Expect(slice, array[1].slice(1, array[1].size - 1))
    }

    @TestCase
    func L0_Test_Matrix_Slice01_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        var slice = matrix01[1, 1..matrix01.colNum]
        @Expect(slice, [
            array[1][1],
            array[2][1],
            array[3][1]
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice02_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        var slice = matrix01[1..matrix01.rowNum, 1]
        @Expect(slice, [
            array[1][1],
            array[2][1],
            array[3][1]
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice02_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        var slice = matrix01[1..matrix01.rowNum, 1]
        @Expect(slice, array[1].slice(1, array[1].size - 1))
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign01_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[1, 1..matrix01.colNum] = [0.0, 0.0, 0.0]

        let array2 = matrix01.data
        @Expect([0.0, 0.0, 0.0], array2.slice(
            1 * matrix01.rowNum + 1, 3
        ))
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign01_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[1, 1..matrix01.colNum] = [0.0, 0.0, 0.0]

        let array2 = matrix01.data
        @Expect([0.0, 0.0, 0.0], [
            array2[1 * matrix01.rowNum + 1],
            array2[2 * matrix01.rowNum + 1],
            array2[3 * matrix01.rowNum + 1]
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign02_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[1..matrix01.rowNum, 1] = [0.0, 0.0, 0.0]

        let array2 = matrix01.data
        @Expect([0.0, 0.0, 0.0], [
            array2[1 * matrix01.rowNum + 1],
            array2[2 * matrix01.rowNum + 1],
            array2[3 * matrix01.rowNum + 1]
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign02_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[1..matrix01.rowNum, 1] = [0.0, 0.0, 0.0]

        let array2 = matrix01.data
        @Expect([0.0, 0.0, 0.0], array2.slice(
            1 * matrix01.rowNum + 1, 3
        ))
    }

    @TestCase
    func L0_Test_Matrix_Slice_03_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        let slice = matrix01[1..3, 1..2]
        @Expect(slice.data, [
            -2.95, -2.69
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_03_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        let slice = matrix01[1..3, 1..2]
        @Expect(slice.data, [
            -2.95, -0.95
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign03_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[1..3, 1..2] = Matrix(
            [
                [0.0],
                [0.0]
            ]
        )
        @Expect(matrix01.data.slice(
            1 * matrix01.colNum + 1, 1
        ), [0.0])
        @Expect(matrix01.data.slice(
            2 * matrix01.colNum + 1, 1
        ), [0.0])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign03_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[1..3, 1..2] = Matrix(
            [
                [0.0, 0.0]
            ]
        , order: StorageOrder.ColumnMajor)
        @Expect(matrix01.data.slice(
            1 * matrix01.colNum + 1, 1
        ), [0.0])
        @Expect(matrix01.data.slice(
            2 * matrix01.colNum + 1, 1
        ), [0.0])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign03_03(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[1..3, 1..2] = Matrix(
            [
                [0.0], [0.0]
            ]
        )
        @Expect(matrix01.data.slice(
            1 * matrix01.rowNum + 1, 2
        ), [0.0, 0.0])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign03_04(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[1..3, 1..2] = Matrix(
            [
                [0.0, 0.0]
            ]
        , order: StorageOrder.ColumnMajor)
        @Expect(matrix01.data.slice(
            1 * matrix01.rowNum + 1, 2
        ), [0.0, 0.0])
    }

    @TestCase
    func L0_Test_Matrix_Slice_04_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        let slice = matrix01[[0, 2], 2..3]
        @Expect(slice.data, [
            2.05, -2.90
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_04_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        let slice = matrix01[[0, 2], 2..3]
        @Expect(slice.data, [
            1.58, -2.90
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign04_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[[0, 2], 2..3] = Matrix(
            [
                [0.0], [0.0]
            ]
        )
        @Expect(matrix01.data[0 * matrix01.colNum + 2], 0.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 2], 0.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign04_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[[0, 2], 2..3] = Matrix(
            [
                [0.0], [0.0]
            ]
        )
        @Expect(matrix01.data[2 * matrix01.rowNum + 0], 0.0)
        @Expect(matrix01.data[2 * matrix01.rowNum + 2], 0.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign04_03(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[[0, 2], 2..3] = Matrix(
            [
                [0.0, 1.0]
            ]
        , order: StorageOrder.ColumnMajor)
        @Expect(matrix01.data[2 * matrix01.rowNum + 0], 0.0)
        @Expect(matrix01.data[2 * matrix01.rowNum + 2], 1.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign04_04(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[[0, 2], 2..3] = Matrix(
            [
                [0.0, 1.0]
            ]
        , order: StorageOrder.ColumnMajor)
        @Expect(matrix01.data[0 * matrix01.colNum + 2], 0.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 2], 1.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_05_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        let slice = matrix01[2..3, [0, 2]]
        @Expect(slice.data, [
            1.58, -2.90
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_05_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        let slice = matrix01[2..3, [0, 2]]
        @Expect(slice.data, [
            2.05, -2.90
        ])
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign05_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[2..3, [0, 2]] = Matrix(
            [
                [0.0, 1.0]
            ])
        @Expect(matrix01.data[2 * matrix01.colNum + 0], 0.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 2], 1.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign05_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[2..3, [0, 2]] = Matrix(
            [
                [0.0, 1.0]
            ])
        @Expect(matrix01.data[0 * matrix01.colNum + 2], 0.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 2], 1.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign05_03(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[2..3, [0, 2]] = Matrix(
            [
                [0.0, 1.0]
            ])
        @Expect(matrix01.data[2 * matrix01.colNum + 0], 0.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 2], 1.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign05_04(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[2..3, [0, 2]] = Matrix(
            [
                [0.0], [1.0]
            ], order: StorageOrder.ColumnMajor)
        @Expect(matrix01.data[0 * matrix01.colNum + 2], 0.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 2], 1.0)
    }

    func L0_Test_Matrix_Slice_06_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        let slice = matrix01[[0, 2], [0, 2]]
        @Expect(slice.data, [
            1.80, 2.05,
            1.58, -2.90
        ])
    }

    func L0_Test_Matrix_Slice_06_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        let slice = matrix01[[0, 2], [0, 2]]
        @Expect(slice.data, [
            1.80, 2.05,
            1.58, -2.90
        ])
        @Expect(slice.storageOrder == StorageOrder.ColumnMajor, true)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign06_01(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array)
        matrix01[[0, 2], [0, 2]] = Matrix(
            [
                [0.0, 1.0],
                [2.0, 3.0]
            ])
        @Expect(matrix01.data[0 * matrix01.rowNum + 0], 0.0)
        @Expect(matrix01.data[0 * matrix01.rowNum + 2], 1.0)
        @Expect(matrix01.data[2 * matrix01.rowNum + 0], 2.0)
        @Expect(matrix01.data[2 * matrix01.rowNum + 2], 3.0)
    }

    @TestCase
    func L0_Test_Matrix_Slice_Assign06_02(): Unit {
        let array = [
            [1.80, 2.88, 2.05, -0.89],
            [5.25, -2.95, -0.95, -3.80],
            [1.58, -2.69, -2.90, -1.04],
            [-1.11, -0.66, -0.59, 0.80]
        ]
        var matrix01 = Matrix(array, order: StorageOrder.ColumnMajor)
        matrix01[[0, 2], [0, 2]] = Matrix(
            [
                [0.0, 1.0],
                [2.0, 3.0]
            ])
        @Expect(matrix01.data[0 * matrix01.colNum + 0], 0.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 0], 1.0)
        @Expect(matrix01.data[0 * matrix01.colNum + 2], 2.0)
        @Expect(matrix01.data[2 * matrix01.colNum + 2], 3.0)
    }

    @TestCase
    func L0_Test_Matrix_Concat01_01(): Unit {
        let array1 = [
            [1.1, 1.1, 1.1],
            [2.2, 2.2, 2.2]
        ]
        let array2 = [
            [3.3, 3.3, 3.3],
            [4.4, 4.4, 4.4]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Row)
        @Expect(concatMatrix.data, [
            1.1, 1.1, 1.1,
            2.2, 2.2, 2.2,
            3.3, 3.3, 3.3,
            4.4, 4.4, 4.4
        ])
    }

    @TestCase
    func L0_Test_Matrix_Concat01_02(): Unit {
        let array1 = [
            [1.1, 1.1, 1.1],
            [2.2, 2.2, 2.2]
        ]
        let array2 = [
            [3.0, 6.0],
            [4.0, 7.0],
            [5.0, 8.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Row)
        @Expect(concatMatrix.data, [
            1.1, 1.1, 1.1,
            2.2, 2.2, 2.2,
            3.0, 4.0, 5.0,
            6.0, 7.0, 8.0
        ])
    }

    @TestCase
    func L0_Test_Matrix_Concat01_03(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let array2 = [
            [3.0, 6.0],
            [4.0, 7.0],
            [5.0, 8.0]
        ]
        let matrix1 = Matrix(array1, order: StorageOrder.ColumnMajor)
        let matrix2 = Matrix(array2)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Row)
        let expectData = [
            1.0, 1.0, 1.0, 3.0, 4.0, 5.0,
            2.0, 2.0, 2.0, 6.0, 7.0, 8.0
        ]
        @Expect(concatMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Matrix_Concat01_04(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let array2 = [
            [3.0, 4.0, 5.0],
            [6.0, 7.0, 8.0]
        ]
        let matrix1 = Matrix(array1, order: StorageOrder.ColumnMajor)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Row)
        let expectData = [
            1.0, 1.0, 1.0, 3.0, 4.0, 5.0,
            2.0, 2.0, 2.0, 6.0, 7.0, 8.0
        ]
        @Expect(concatMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Matrix_Concat01_05(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let array2 = [
            [3.0, 4.0, 5.0],
            [6.0, 7.0, 8.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Column)
        let expectData = [
            1.0, 1.0, 1.0, 3.0, 4.0, 5.0,
            2.0, 2.0, 2.0, 6.0, 7.0, 8.0
        ]
        @Expect(concatMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Matrix_Concat01_06(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let array2 = [
            [3.0, 4.0],
            [5.0, 6.0],
            [7.0, 8.0]
        ]
        let matrix1 = Matrix(array1, order: StorageOrder.ColumnMajor)
        let matrix2 = Matrix(array2)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Column)
        let expectData = [
            1.0, 1.0, 1.0, 
            2.0, 2.0, 2.0,
            3.0, 5.0, 7.0,
            4.0, 6.0, 8.0
        ]
        @Expect(concatMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Matrix_Concat01_07(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let array2 = [
            [3.0, 4.0],
            [5.0, 6.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Column)
        let expectData = [
            1.0, 1.0, 1.0, 3.0, 5.0,
            2.0, 2.0, 2.0, 4.0, 6.0
        ]
        @Expect(concatMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Matrix_Concat01_08(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let array2 = [
            [3.0, 4.0, 5.0],
            [6.0, 7.0, 8.0]
        ]
        let matrix1 = Matrix(array1, order: StorageOrder.ColumnMajor)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let concatMatrix = matrix1.concat(matrix2, axis: Axis.Column)
        let expectData = [
            1.0, 1.0, 1.0, 
            2.0, 2.0, 2.0,
            3.0, 4.0, 5.0,
            6.0, 7.0, 8.0
        ]
        @Expect(concatMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Transpose_01(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let matrix1 = Matrix(array1)
        let transposedMatrix = matrix1.transpose()
        let expectData = [
            1.0, 2.0,
            1.0, 2.0,
            1.0, 2.0
        ]
        @Expect(transposedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Transpose_02(): Unit {
        let array1 = [
            [1.0, 1.0, 1.0],
            [2.0, 2.0, 2.0]
        ]
        let matrix1 = Matrix(array1, order: StorageOrder.ColumnMajor)
        let transposedMatrix = matrix1.transpose()
        let expectData = [
            1.0, 2.0,
            1.0, 2.0,
            1.0, 2.0
        ]
        @Expect(transposedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Negative_01(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let matrix1 = Matrix(array1)
        let negatedMatrix = -matrix1
        let expectData = [
            -1.0, -2.0, -3.0,
            -4.0, -5.0, -6.0
        ]
        @Expect(negatedMatrix.data, expectData)
        @Expect(matrix1 != negatedMatrix, true)
    }

    @TestCase
    func L0_Test_Add_01(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0, 4.0],
            [3.0, 2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let addedMatrix = matrix1 + matrix2
        let expectData = [
            7.0, 7.0, 7.0,
            7.0, 7.0, 7.0
        ]
        @Expect(addedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Add_02(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let matrix1 = Matrix(array1)
        let addedMatrix = matrix1 + 1.0
        let expectData = [
            2.0, 3.0, 4.0,
            5.0, 6.0, 7.0
        ]
        @Expect(addedMatrix.data, expectData)
        @Expect(matrix1 != addedMatrix, true)
    }

    @TestCase
    func L0_Test_Subtract_01(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0, 4.0],
            [3.0, 2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let subtractedMatrix = matrix1 - matrix2
        let expectData = [
            -5.0, -3.0, -1.0,
            1.0, 3.0, 5.0
        ]
        @Expect(subtractedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_Subtract_02(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let matrix1 = Matrix(array1)
        let subtractedMatrix = matrix1 - 1.0
        let expectData = [
            0.0, 1.0, 2.0,
            3.0, 4.0, 5.0
        ]
        @Expect(subtractedMatrix.data, expectData)
        @Expect(matrix1 != subtractedMatrix, true)
    }

    @TestCase
    func L0_Test_Multiply_01(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let multiplyMatrix = Matrix(array1) * 2.0
        let expectData = [
            2.0, 4.0, 6.0,
            8.0, 10.0, 12.0
        ]
        @Expect(multiplyMatrix.data, expectData)
        @Expect(Matrix(array1) != multiplyMatrix, true)
    }

    @TestCase
    func L0_Test_Multiply_02(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let multiplyMatrix = 2.0 * Matrix(array1)
        let expectData = [
            2.0, 4.0, 6.0,
            8.0, 10.0, 12.0
        ]
        @Expect(multiplyMatrix.data, expectData)
        @Expect(Matrix(array1) != multiplyMatrix, true)
    }

    @TestCase
    func L0_Test_MatMul_01(): Unit {
        let array1 = [
            [1.0, 2.0],
            [3.0, 4.0]
        ]
        let array2 = [
            [5.0, 6.0],
            [7.0, 8.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let multipliedMatrix = matrix1 * matrix2
        let expectData = [
            19.0, 22.0,
            43.0, 50.0
        ]
        @Expect(multipliedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_MatMul_02(): Unit {
        let array1 = [
            [1.0, 3.0],
            [2.0, 4.0]
        ]
        let array2 = [
            [5.0, 7.0],
            [6.0, 8.0]
        ]
        let matrix1 = Matrix(array1, order: StorageOrder.ColumnMajor)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let multipliedMatrix = matrix1 * matrix2
        let expectData = [
            19.0, 22.0,
            43.0, 50.0
        ]
        @Expect(multipliedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_MatMul_03(): Unit {
        let array1 = [
            [1.0, 2.0],
            [3.0, 4.0]
        ]
        let array2 = [
            [5.0, 7.0],
            [6.0, 8.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let multipliedMatrix = matrix1 * matrix2
        let expectData = [
            19.0, 22.0,
            43.0, 50.0
        ]
        @Expect(multipliedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_MatMul_04(): Unit {
        let array1 = [
            [1.0, 3.0],
            [2.0, 4.0]
        ]
        let array2 = [
            [5.0, 6.0],
            [7.0, 8.0]
        ]
        let matrix1 = Matrix(array1, order: StorageOrder.ColumnMajor)
        let matrix2 = Matrix(array2)
        let multipliedMatrix = matrix1 * matrix2
        let expectData = [
            19.0, 22.0,
            43.0, 50.0
        ]
        @Expect(multipliedMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_identity_01(): Unit {
        let array = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0],
            [7.0, 8.0, 9.0]
        ]
        let identityMatrix = Matrix(array).identity()
        let expectData = [
            1.0, 0.0, 0.0,
            0.0, 1.0, 0.0,
            0.0, 0.0, 1.0
        ]
        @Expect(identityMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_identity_02(): Unit {
        let array = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let identityMatrix = Matrix(array).identity()
        let expectData = [
            1.0, 0.0, 0.0,
            0.0, 1.0, 0.0
        ]
        @Expect(identityMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_random_01(): Unit {
        let array = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let randomMatrix = Matrix(array).random()
        @Expect(randomMatrix.data != array.flatten(), true)
    }

    @TestCase
    func L0_Test_ElementWise_Mul_01(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0, 4.0],
            [3.0, 2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let elementWiseMatrix = matrix1.elementWise() * matrix2
        let expectData = [
            6.0, 10.0, 12.0,
            12.0, 10.0, 6.0
        ]
        @Expect(elementWiseMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_ElementWise_Mul_02(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0],
            [4.0, 3.0],
            [2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let elementWiseMatrix = matrix1.elementWise() * matrix2
        let expectData = [
            6.0, 8.0, 6.0,
            20.0, 15.0, 6.0
        ]
        @Expect(elementWiseMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_ElementWise_Mul_03(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0, 4.0],
            [3.0, 2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let elementWiseMatrix = matrix1 * matrix2.elementWise()
        let expectData = [
            6.0, 10.0, 12.0,
            12.0, 10.0, 6.0
        ]
        @Expect(elementWiseMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_ElementWise_Div_01(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0, 4.0],
            [3.0, 2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let elementWiseMatrix = matrix1.elementWise() / matrix2
        let expectData = [
            1.0 / 6.0, 2.0 / 5.0, 3.0 / 4.0,
            4.0 / 3.0, 5.0 / 2.0, 6.0 / 1.0
        ]
        @Expect(elementWiseMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_ElementWise_Div_02(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0],
            [4.0, 3.0],
            [2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2, order: StorageOrder.ColumnMajor)
        let elementWiseMatrix = matrix1.elementWise() / matrix2
        let expectData = [
            1.0 / 6.0, 2.0 / 4.0, 3.0 / 2.0,
            4.0 / 5.0, 5.0 / 3.0, 6.0 / 1.0
        ]
        @Expect(elementWiseMatrix.data, expectData)
    }

    @TestCase
    func L0_Test_ElementWise_Div_03(): Unit {
        let array1 = [
            [1.0, 2.0, 3.0],
            [4.0, 5.0, 6.0]
        ]
        let array2 = [
            [6.0, 5.0, 4.0],
            [3.0, 2.0, 1.0]
        ]
        let matrix1 = Matrix(array1)
        let matrix2 = Matrix(array2)
        let elementWiseMatrix = matrix1 / matrix2.elementWise()
        let expectData = [
            1.0 / 6.0, 2.0 / 5.0, 3.0 / 4.0,
            4.0 / 3.0, 5.0 / 2.0, 6.0 / 1.0
        ]
        @Expect(elementWiseMatrix.data, expectData)
    }
}
