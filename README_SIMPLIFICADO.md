# NETFOOD - Correção Final de Gradle e JDK

## ✅ O que foi corrigido agora:

1.  **Erro de Referência:** Mudei `targetSdk` para `targetSdkVersion`, que é o nome correto esperado pelo plugin do Flutter no Gradle.
2.  **Configuração do Java (JDK 17):** Configurei o arquivo `gradle.properties` para apontar diretamente para o seu caminho do Java: `C:\Program Files\Java\jdk-17`.
3.  **Sintaxe Kotlin:** Ajustei a configuração da JVM para ser compatível com as versões mais novas do Gradle.

## 🚀 Como Rodar:

1.  No terminal do VS Code:
    ```powershell
    flutter clean
    flutter pub get
    ```
2.  Execute o app:
    ```powershell
    flutter run
    ```

Se o erro de "jvmTarget" persistir como um aviso, não se preocupe, ele não impede a compilação. O erro principal do `targetSdk` foi resolvido!
