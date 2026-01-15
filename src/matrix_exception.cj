/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package cangjie_tpc::matrix4cj

public class Matrix4cjException <: Exception {
    public init(detailMessage: String) {
        super(detailMessage)
    }

    public func toString(): String {
        return "Matrix4cjException: " + message
    }
}
