import SwiftCompilerPlugin
import SwiftSyntaxMacros

@main
struct AemiLegacyPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        LoggableMacro.self
    ]
}
