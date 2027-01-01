Product {
    name: "propagate_const"
    files: [
        "README.md",
        "propagate_const.h",
    ]
    Export {
        Depends { name: "cpp" }
        cpp.includePaths: exportingProduct.sourceDirectory
    }
}
