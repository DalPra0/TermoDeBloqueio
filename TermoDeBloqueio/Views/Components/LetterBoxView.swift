import SwiftUI
import Foundation

struct LetterBoxView: View {
    let letter: String
    let status: LetterStatus
    var size: CGFloat = 62
    
    @State private var scale: CGFloat = 1.0
    @State private var hasAnimated = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion
    
    private var fontSize: CGFloat {
        size * 0.52
    }
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6)
                .fill(backgroundColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .strokeBorder(borderColor, lineWidth: 2)
                )
            
            if !letter.isEmpty {
                ZStack {
                    Text(letter.uppercased())
                        .font(.system(size: fontSize, weight: .bold))
                        .foregroundColor(textColor)
                    
                    // Símbolos de acessibilidade para daltonismo
                    if status != .none {
                        VStack {
                            Spacer()
                            HStack {
                                Spacer()
                                Image(systemName: statusSymbol)
                                    .font(.system(size: fontSize * 0.35, weight: .bold))
                                    .foregroundColor(textColor.opacity(0.9))
                                    .padding(3)
                            }
                        }
                    }
                }
            }
        }
        .frame(width: size, height: size)
        .scaleEffect(scale)
        .animation(reduceMotion ? nil : .spring(response: 0.3, dampingFraction: 0.6), value: scale)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityHint(accessibilityHint)
        .accessibilityAddTraits(accessibilityTraits)
        .onChange(of: letter) { oldValue, newValue in
            if !newValue.isEmpty && oldValue.isEmpty && !reduceMotion {
                scale = 1.1
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    scale = 1.0
                }
            }
        }
        .onChange(of: status) { oldValue, newValue in
            if newValue != .none && !hasAnimated && !reduceMotion {
                hasAnimated = true
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    scale = 1.05
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                        scale = 1.0
                    }
                }
            }
        }
    }
    
    private var backgroundColor: Color {
        switch status {
        case .none:
            return DesignTokens.Colors.cardBackground
        case .wrong:
            return DesignTokens.Colors.absent
        case .misplaced:
            return DesignTokens.Colors.wrongPosition
        case .correct:
            return DesignTokens.Colors.correctPosition
        }
    }
    
    private var borderColor: Color {
        switch status {
        case .none:
            return letter.isEmpty ? DesignTokens.Colors.separator : DesignTokens.Colors.textTertiary
        default:
            return Color.clear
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
    
    // MARK: - Símbolos para Acessibilidade (Daltonismo)
    private var statusSymbol: String {
        switch status {
        case .correct:
            return "checkmark.circle.fill"
        case .misplaced:
            return "arrow.triangle.2.circlepath"
        case .wrong:
            return "xmark.circle.fill"
        case .none:
            return ""
        }
    }
    
    // MARK: - VoiceOver Acessibilidade
    private var accessibilityLabel: String {
        if letter.isEmpty {
            return "Posição vazia"
        }
        
        let letterName = letter.uppercased()
        switch status {
        case .correct:
            return "Letra \(letterName), posição correta"
        case .misplaced:
            return "Letra \(letterName), existe mas posição errada"
        case .wrong:
            return "Letra \(letterName), não existe na palavra"
        case .none:
            return "Letra \(letterName)"
        }
    }
    
    private var accessibilityHint: String {
        switch status {
        case .correct:
            return "Esta letra está na posição correta"
        case .misplaced:
            return "Esta letra existe na palavra mas em outra posição"
        case .wrong:
            return "Esta letra não existe na palavra"
        case .none:
            return ""
        }
    }
    
    private var accessibilityTraits: AccessibilityTraits {
        if status != .none {
            return [.isStaticText, .updatesFrequently]
        }
        return .isStaticText
    }
}
