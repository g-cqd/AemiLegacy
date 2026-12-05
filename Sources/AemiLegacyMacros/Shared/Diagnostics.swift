import AemiMacroSupport
import SwiftDiagnostics
import SwiftSyntax

func macroError(_ node: some SyntaxProtocol, domain: String, _ message: String) -> DiagnosticsError {
    DiagnosticsError(diagnostics: [
        MacroDiagnostics.make(node, domain: domain, id: "error", message, severity: .error)
    ])
}
