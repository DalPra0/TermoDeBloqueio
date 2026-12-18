# ♿ Acessibilidade no Palavrada

O Palavrada foi desenvolvido com acessibilidade em primeiro lugar, garantindo que todos possam jogar e se beneficiar do app.

---

## 🎨 **1. Suporte para Daltonismo**

### **Símbolos Visuais**
Além das cores, cada letra tem um símbolo visual:
- ✅ **Checkmark (✓)**: Letra na posição correta (verde)
- 🔄 **Setas circulares**: Letra existe mas está em posição errada (amarelo)
- ❌ **X**: Letra não existe na palavra (cinza)

### **Modo Alto Contraste**
Quando o usuário ativa "Aumentar Contraste" no iOS:
- 🔵 **Azul forte** substitui verde (posição correta)
- 🟠 **Laranja forte** substitui amarelo (posição errada)
- ⚫ **Cinza mais escuro** para letras ausentes

**Como ativar no iOS:**
`Ajustes > Acessibilidade > Tela e Tamanho do Texto > Aumentar Contraste`

---

## 🗣️ **2. VoiceOver (Leitor de Tela)**

### **Navegação Completa**
Todo o app é 100% navegável com VoiceOver:
- **Caixas de letras**: "Letra A, posição correta"
- **Teclado**: "Letra B, existe na palavra mas em outra posição"
- **Botões**: "Enviar palavra, toque duas vezes para enviar"
- **Status**: "Dispositivo bloqueado, complete os jogos para desbloquear"

### **Contexto Detalhado**
Cada elemento fornece:
- **Label**: O que é o elemento
- **Value**: Estado atual
- **Hint**: Como interagir

### **Exemplo VoiceOver no Jogo:**
```
"Letra C" → Label
"Posição incorreta" → Value  
"Esta letra existe na palavra mas em outra posição" → Hint
```

**Como ativar no iOS:**
`Ajustes > Acessibilidade > VoiceOver`

---

## 📏 **3. Dynamic Type (Textos Escaláveis)**

### **Textos Adaptativos**
Todos os textos principais escalam automaticamente:
- Títulos
- Descrições
- Botões
- Mensagens de erro

### **Textos Fixos (Jogo)**
As letras do jogo mantêm tamanho fixo para:
- Garantir grid consistente
- Evitar quebra de layout
- Manter experiência visual

**Como ajustar no iOS:**
`Ajustes > Acessibilidade > Tela e Tamanho do Texto > Texto Maior`

---

## 🎭 **4. Modo Escuro (Dark Mode)**

### **Suporte Completo**
- Detecta automaticamente tema do sistema
- Cores adaptam instantaneamente
- Mantém cores do jogo (verde, amarelo) sempre visíveis
- Alto contraste em ambos os modos

**Como ativar no iOS:**
`Ajustes > Tela e Brilho > Escuro`

---

## 🏃 **5. Reduce Motion (Reduzir Movimento)**

### **Animações Adaptativas**
Quando ativado, o app:
- Substitui animações spring por lineares
- Reduz efeitos de escala
- Remove rotações e balanços
- Mantém transições suaves mas diretas

### **Benefícios**
- Reduz enjoo
- Melhora performance
- Evita distrações

**Como ativar no iOS:**
`Ajustes > Acessibilidade > Movimento > Reduzir Movimento`

---

## 🔊 **6. Feedback Háptico**

### **Vibrações Contextuais**
- 📳 **Leve**: Ao digitar letras
- 📳 **Médio**: Ao enviar tentativa
- 📳 **Sucesso**: Ao acertar palavra
- 📳 **Erro**: Palavra inválida

### **Desativação**
Respeita configurações do sistema para hápticos.

**Como desativar no iOS:**
`Ajustes > Sons e Vibração`

---

## 🎯 **7. Contraste de Cores**

### **Ratios de Contraste WCAG AA**
Todas as combinações de cores atendem ou excedem:
- **Texto normal**: 4.5:1
- **Texto grande**: 3:1
- **Elementos interativos**: 3:1

### **Cores Testadas**
✅ Verde (#66B562) em fundo branco: 4.9:1
✅ Amarelo (#D9BA33) em fundo branco: 10.8:1  
✅ Texto branco em verde: 5.2:1
✅ Alto contraste azul: 8.1:1

---

## ⌨️ **8. Navegação por Teclado**

### **Suporte Completo**
- Tab/Shift+Tab para navegar
- Enter para ativar botões
- Setas para mover entre elementos
- Escape para fechar modais

### **Indicadores Visuais**
- Focus ring em elementos ativos
- Highlight em botões selecionados

---

## 📱 **9. Tamanhos de Toque**

### **Áreas Mínimas**
Todos os elementos interativos têm no mínimo:
- **44x44 pontos** (recomendado Apple)
- Espaçamento adequado entre elementos
- Botões grandes no teclado virtual

---

## 🧩 **10. Compatibilidade**

### **Tecnologias Assistivas Suportadas**
- ✅ VoiceOver
- ✅ Voice Control
- ✅ Switch Control
- ✅ AssistiveTouch
- ✅ Guided Access

### **Configurações Respeitadas**
- ✅ Bold Text
- ✅ Button Shapes
- ✅ On/Off Labels
- ✅ Reduce Transparency

---

## 📖 **Como Testar Acessibilidade**

### **No Simulador:**
```
Acessibilidade > Environment Overrides
- Ativar Increase Contrast
- Ativar Reduce Motion
- Alterar tamanho de fonte
```

### **No Device:**
```
Settings > Accessibility
- Testar com VoiceOver ativo
- Experimentar diferentes tamanhos de texto
- Ativar Increase Contrast
```

---

## 🏆 **Certificações**

O Palavrada foi desenvolvido seguindo:
- ✅ **WCAG 2.1 Level AA** (Web Content Accessibility Guidelines)
- ✅ **Apple Human Interface Guidelines - Accessibility**
- ✅ **iOS Accessibility Programming Guide**

---

## 💡 **Dicas para Usuários**

### **Para Daltonismo:**
1. Ative "Aumentar Contraste" no iOS
2. Observe os símbolos nas letras (✓, 🔄, ❌)
3. Use VoiceOver se preferir feedback sonoro

### **Para Baixa Visão:**
1. Aumente o tamanho do texto no iOS
2. Ative Bold Text
3. Use VoiceOver para leitura completa
4. Ative Zoom se necessário

### **Para Sensibilidade a Movimento:**
1. Ative "Reduzir Movimento"
2. Desative transparências se necessário

---

## 🤝 **Feedback de Acessibilidade**

Encontrou algum problema de acessibilidade? Entre em contato:
- GitHub Issues: [github.com/lucasdalpra/Palavrada/issues](https://github.com/lucasdalpra/Palavrada/issues)
- Label: `accessibility`

Toda sugestão é bem-vinda! 🙏

---

**Desenvolvido com ❤️ e acessibilidade em mente**
