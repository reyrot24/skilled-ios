//
//  Navbar.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 30/05/2026.
//

import SwiftUI

struct NavBarConfig {
    var title: String
    var showBack: Bool = false
    var showSearch: Bool = false
    var searchPlaceholder: String = "Search"
    var trailingButtons: [NavBarButton] = []
    var leadingButtons: [NavBarButton] = []
    var backgroundColor: Color = Color("AppBackground")
    var textColor: Color = .primary
    
    init(
        title: String,
        showBack: Bool = false,
        showSearch: Bool = false,
        searchPlaceholder: String = "Search",
        trailingButtons: [NavBarButton] = [],
        leadingButtons: [NavBarButton] = [],
        backgroundColor: Color = Color("AppBackground"),
        textColor: Color = .primary
    ) {
        self.title = title
        self.showBack = showBack
        self.showSearch = showSearch
        self.searchPlaceholder = searchPlaceholder
        self.trailingButtons = trailingButtons
        self.leadingButtons = leadingButtons
        self.backgroundColor = backgroundColor
        self.textColor = textColor
    }
}

struct NavBarButton: Identifiable {
    let id = UUID()
    let icon: String
    let action: () -> Void
}

struct PixelNavBar: View {
    let config: NavBarConfig
    @Environment(\.dismiss) private var dismiss
    static let height: CGFloat = 70
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        HStack {
            HStack(spacing: 10){
                if(config.showBack){
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                    }.buttonStyle(.glass)
                }
                ForEach(config.leadingButtons) {
                    button in Button {
                        button.action()
                    } label: {
                        Image(systemName: button.icon).foregroundStyle(colorScheme == .dark ? .white : .primary)
                    }
                }
                
                Spacer()
                
                if config.showSearch {
                    PixelTextField(title: config.searchPlaceholder, text: .constant(""), color: .clear)
                } else {
                    Text(config.title)
                        .foregroundStyle(config.textColor)
                        .font(.pixelSubtitle)
                }
                
                Spacer()
                
                HStack(spacing: 10) {
                    ForEach(config.trailingButtons) { button in
                        Button {
                            button.action()
                        } label: {
                            Image(systemName: button.icon)
                        }
                    }
                }
            }
            .padding()
            .frame(height: Self.height)
            .frame(maxWidth: .infinity)
            .background(config.backgroundColor)
            .zIndex(1)
        }
    }}
