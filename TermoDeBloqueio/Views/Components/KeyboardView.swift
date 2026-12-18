import SwiftUI
import Foundation

struct KeyboardView: View {
    let currentGuess: String
    let keyboardStatus: [String: LetterStatus]
    let onLetterTap: (String) -> Void
    let onDeleteTap: () -> Void
    let onEnterTap: () -> Void
    
    let rows = [
        ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"],
        ["A", "S", "D", "F", "G", "H", "J", "K", "L"],
        ["ENTER", "Z", "X", "C", "V", "B", "N", "M", "⌫"]
    ]
    
    var body: some View {
        VStack(spacing: 8) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: 6) {
                    ForEach(row, id: \.self) { key in
                        KeyButton(
                            key: key,
                            status: keyboardStatus[key] ?? .none,
                            action: {
                                handleKeyPress(key)
                            }
                        )
                    }
                }
            }
        }
        .padding(.horizontal)
        .padding(.bottom)
    }
    
    private func handleKeyPress(_ key: String) {
        switch key {
        case "ENTER":
            onEnterTap()
        case "⌫":
            onDeleteTap()
        default:
            onLetterTap(key)
        }
    }
}

extension KeyboardView {
    init(viewModel: GameViewModel) {
        self.currentGuess = viewModel.currentGuess
        self.keyboardStatus = viewModel.keyboardStatus
        self.onLetterTap = { viewModel.addLetter($0) }
        self.onDeleteTap = { viewModel.deleteLetter() }
        self.onEnterTap = { viewModel.submitGuess() }
    }
}

struct KeyButton: View {
    let key: String
    let status: LetterStatus
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = true
            }
            
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
            
            action()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.easeInOut(duration: 0.1)) {
                    isPressed = false
                }
            }
        }) {
            Text(key)
                .font(.system(size: isSpecialKey ? 15 : 22, weight: .bold, design: .rounded))
                .foregroundColor(textColor)
                .frame(maxWidth: isSpecialKey ? 70 : .infinity)
                .frame(height: 56)
                .background(backgroundColor)
                .cornerRadius(8)
                .shadow(color: backgroundColor.opacity(0.3), radius: isPressed ? 1 : 4, y: isPressed ? 0 : 2)
        }
        .scaleEffect(isPressed ? 0.94 : 1.0)
        .animation(.easeInOut(duration: 0.1), value: isPressed)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityHint(accessibilityHint)
        .accessibilityAddTraits(.isButton)
        .accessibilityValue(accessibilityValue)
    }
    
    private var isSpecialKey: Bool {
        key == "ENTER" || key == "⌫"
    }
    
    private var accessibilityLabel: String {
        if key == "ENTER" {
            return "Enviar palavra"
        } else if key == "⌫" {
            return "Apagar letra"
        } else {
            return "Letra \(key)"
        }
    }
    
    private var accessibilityHint: String {
        if key == "ENTER" {
            return "Toque duas vezes para enviar a palavra atual"
        } else if key == "⌫" {
            return "Toque duas vezes para apagar a última letra"
        } else {
            switch status {
            case .correct:
                return "Esta letra já foi encontrada na posição correta"
            case .misplaced:
                return "Esta letra existe na palavra mas em outra posição"
            case .wrong:
                return "Esta letra não existe na palavra"
            case .none:
                return "Toque duas vezes para adicionar esta letra"
            }
        }
    }
    
    private var accessibilityValue: String {
        switch status {
        case .correct:
            return "Posição correta"
        case .misplaced:
            return "Posição incorreta"
        case .wrong:
            return "Letra ausente"
        case .none:
            return ""
        }
    }
    
    private var backgroundColor: Color {
        switch status {
        case .none:
            return DesignTokens.Colors.keyDefault
        case .wrong:
            return DesignTokens.Colors.absent
        case .misplaced:
            return DesignTokens.Colors.wrongPosition
        case .correct:
            return DesignTokens.Colors.correctPosition
        }
    }
    
    private var textColor: Color {
        switch status {
        case .none:
            return DesignTokens.Colors.textPrimary
        default:
            return .white
        }
    }
}
