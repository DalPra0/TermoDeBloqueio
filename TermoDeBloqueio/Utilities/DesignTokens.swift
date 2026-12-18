import SwiftUI

struct DesignTokens {
    
    struct Colors {
        // Cores principais do jogo (sempre as mesmas em light/dark)
        static let termoGreen = Color(red: 0.40, green: 0.71, blue: 0.38)
        static let duetoYellow = Color(red: 0.85, green: 0.73, blue: 0.20)
        static let quartetoBlue = Color(red: 0.35, green: 0.65, blue: 0.85)
        
        // Backgrounds adaptáveis
        static let background = Color(uiColor: UIColor.systemBackground)
        static let backgroundSecondary = Color(uiColor: UIColor.secondarySystemBackground)
        static let backgroundTertiary = Color(uiColor: UIColor.tertiarySystemBackground)
        static let backgroundGrouped = Color(uiColor: UIColor.systemGroupedBackground)
        
        // Backgrounds customizados para telas específicas
        static let menuBackground = Color(light: Color(red: 0.96, green: 0.96, blue: 0.97),
                                          dark: Color(red: 0.11, green: 0.11, blue: 0.11))
        
        static let lockScreenBlocked = Color(light: Color(red: 0.10, green: 0.10, blue: 0.10),
                                             dark: Color(red: 0.05, green: 0.05, blue: 0.05))
        
        static let lockScreenUnlocked = Color(light: Color(red: 0.35, green: 0.66, blue: 0.33),
                                               dark: Color(red: 0.30, green: 0.60, blue: 0.28))
        
        // Textos adaptáveis
        static let textPrimary = Color(uiColor: UIColor.label)
        static let textSecondary = Color(uiColor: UIColor.secondaryLabel)
        static let textTertiary = Color(uiColor: UIColor.tertiaryLabel)
        static let textDisabled = Color(uiColor: UIColor.quaternaryLabel)
        
        // Status (sempre os mesmos)
        static let success = termoGreen
        static let warning = duetoYellow
        static let error = Color(red: 0.90, green: 0.30, blue: 0.30)
        static let info = quartetoBlue
        
        // MARK: - Cores do jogo de palavras com suporte a alto contraste
        static var correctPosition: Color {
            if UIAccessibility.isDarkerSystemColorsEnabled {
                // Azul forte para alto contraste (evita verde/vermelho)
                return Color(red: 0.20, green: 0.60, blue: 0.95)
            }
            return termoGreen
        }
        
        static var wrongPosition: Color {
            if UIAccessibility.isDarkerSystemColorsEnabled {
                // Laranja forte para alto contraste
                return Color(red: 0.95, green: 0.60, blue: 0.20)
            }
            return duetoYellow
        }
        
        static var absent: Color {
            if UIAccessibility.isDarkerSystemColorsEnabled {
                return Color(light: Color(red: 0.60, green: 0.60, blue: 0.60),
                            dark: Color(red: 0.30, green: 0.30, blue: 0.30))
            }
            return Color(light: Color(red: 0.75, green: 0.75, blue: 0.75),
                        dark: Color(red: 0.23, green: 0.23, blue: 0.23))
        }
        
        // Teclado adaptável
        static let keyDefault = Color(light: Color(red: 0.85, green: 0.85, blue: 0.85),
                                      dark: Color(red: 0.45, green: 0.45, blue: 0.45))
        static let keyPressed = Color(light: Color(red: 0.70, green: 0.70, blue: 0.70),
                                      dark: Color(red: 0.55, green: 0.55, blue: 0.55))
        
        // Cards e elementos UI
        static let cardBackground = Color(uiColor: UIColor.systemBackground)
        static let cardShadow = Color.black.opacity(0.08)
        static let separator = Color(uiColor: UIColor.separator)
    }
    
    struct Typography {
        // MARK: - Dynamic Type Support
        // Títulos principais com suporte a Dynamic Type
        static var largeTitle: Font {
            .system(.largeTitle, design: .rounded, weight: .bold)
        }
        
        static var title: Font {
            .system(.title, design: .rounded, weight: .bold)
        }
        
        static var title2: Font {
            .system(.title2, design: .rounded, weight: .semibold)
        }
        
        static var title3: Font {
            .system(.title3, design: .rounded, weight: .semibold)
        }
        
        static var headline: Font {
            .system(.headline, design: .rounded)
        }
        
        static var body: Font {
            .system(.body, design: .rounded)
        }
        
        static var callout: Font {
            .system(.callout, design: .rounded)
        }
        
        static var subheadline: Font {
            .system(.subheadline, design: .rounded)
        }
        
        static var footnote: Font {
            .system(.footnote, design: .rounded)
        }
        
        static var caption: Font {
            .system(.caption, design: .rounded)
        }
        
        // MARK: - Tamanhos fixos (para jogo de letras)
        static func display(size: CGFloat = 34) -> Font {
            .system(size: size, weight: .bold, design: .rounded)
        }
        
        static func title1(size: CGFloat = 28) -> Font {
            .system(size: size, weight: .bold, design: .rounded)
        }
        
        static func body(size: CGFloat = 17) -> Font {
            .system(size: size, weight: .regular, design: .rounded)
        }
        
        static func bodyBold(size: CGFloat = 17) -> Font {
            .system(size: size, weight: .semibold, design: .rounded)
        }
        
        static func caption(size: CGFloat = 14) -> Font {
            .system(size: size, weight: .regular, design: .rounded)
        }
        
        static func captionBold(size: CGFloat = 14) -> Font {
            .system(size: size, weight: .semibold, design: .rounded)
        }
        
        static func gameLetter(size: CGFloat) -> Font {
            .system(size: size * 0.55, weight: .bold, design: .rounded)
        }
        
        static func keyboard(size: CGFloat = 18) -> Font {
            .system(size: size, weight: .semibold, design: .rounded)
        }
    }
    
    struct Spacing {
        static let xxxs: CGFloat = 2
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
        static let xxxl: CGFloat = 64
    }
    
    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xlarge: CGFloat = 24
    }
    
    struct Shadows {
        static func small(color: Color = .black) -> some View {
            EmptyView().shadow(color: color.opacity(0.08), radius: 4, y: 2)
        }
        
        static func medium(color: Color = .black) -> some View {
            EmptyView().shadow(color: color.opacity(0.12), radius: 8, y: 4)
        }
        
        static func large(color: Color = .black) -> some View {
            EmptyView().shadow(color: color.opacity(0.16), radius: 16, y: 8)
        }
        
        static func button(color: Color) -> some View {
            EmptyView().shadow(color: color.opacity(0.25), radius: 12, y: 6)
        }
    }
    
    struct Animations {
        static var quick: Animation {
            UIAccessibility.isReduceMotionEnabled ? .linear(duration: 0.15) : .spring(response: 0.3, dampingFraction: 0.7)
        }
        
        static var standard: Animation {
            UIAccessibility.isReduceMotionEnabled ? .linear(duration: 0.2) : .spring(response: 0.4, dampingFraction: 0.75)
        }
        
        static var smooth: Animation {
            UIAccessibility.isReduceMotionEnabled ? .linear(duration: 0.25) : .spring(response: 0.5, dampingFraction: 0.8)
        }
        
        static var bounce: Animation {
            UIAccessibility.isReduceMotionEnabled ? .linear(duration: 0.3) : .spring(response: 0.6, dampingFraction: 0.6)
        }
        
        static var celebration: Animation {
            UIAccessibility.isReduceMotionEnabled ? .linear(duration: 0.3) : .spring(response: 0.8, dampingFraction: 0.5)
        }
    }
    
    struct GameBoxSizes {
        static func termo(availableWidth: CGFloat) -> CGFloat {
            let spacing: CGFloat = Spacing.xxs * 4
            let available = availableWidth - spacing
            return min(available / 5, 60)
        }
        
        static func dueto(availableWidth: CGFloat) -> CGFloat {
            let spacing: CGFloat = Spacing.xxs * 4
            let available = availableWidth - spacing
            return min(available / 5, 50)
        }
        
        static func quarteto(availableWidth: CGFloat) -> CGFloat {
            let spacing: CGFloat = Spacing.xxs * 4
            let available = availableWidth - spacing
            return max(min(available / 5, 36), 28)
        }
    }
}

extension View {
    func designShadow(_ style: DesignTokens.Shadows.Type = DesignTokens.Shadows.self) -> some View {
        self
    }
}

// MARK: - Color Extension para Dark Mode
extension Color {
    init(light: Color, dark: Color) {
        self.init(uiColor: UIColor(light: UIColor(light), dark: UIColor(dark)))
    }
}

extension UIColor {
    convenience init(light: UIColor, dark: UIColor) {
        self.init { traitCollection in
            switch traitCollection.userInterfaceStyle {
            case .dark:
                return dark
            default:
                return light
            }
        }
    }
}
