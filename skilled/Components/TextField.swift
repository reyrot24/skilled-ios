import SwiftUI
/// Pixel Custom Text Field
/// - Parameters:
///   - title: The placeholder / title of the field
///   - @Binding text: the binding state associated with the value of the field
///   - isSecure: boolean that checks if the field is a password / secure field or a normal text field
///   - width: width of the text field
///   
struct PixelTextField: View {
    let title: String
    @Binding var text: String
    var color: Color = .white

    var isSecure: Bool = false
    var isTextArea: Bool = false
    var width: CGFloat? = nil
    
    var body: some View {
        Group {
            if isSecure {
                SecureField(title, text: $text)
            } else {
                TextField(title, text: $text, axis: .vertical)
                    .textInputAutocapitalization(.never)
                    
            }
        }
        .font(.pixelSubtitle)
        .textFieldStyle(.plain)
        .padding()
        .background(
            .ultraThinMaterial,
            in: RoundedRectangle(cornerRadius: 14)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .strokeBorder(color, lineWidth: 1)
        )
        .foregroundStyle(.primary)
    }
}
