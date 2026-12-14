// The storefront wrapper. All functionality lives in the binary frameworks; this target
// exists so the package can attach the dependencies a binaryTarget cannot declare (the
// Kotlin core and the LiteRT-LM engine), and so `import Yonc` is the only import a partner
// ever needs: the shell facade AND the Kotlin-exported types both re-export through it.
@_exported import YoncSdk
@_exported import YoncCore
