//
//  ScreenLayout.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 30/05/2026.
//

import SwiftUI

struct ScreenLayout<Content: View>: View {
    var navBar: PixelNavBar? = nil
    var content: Content? = nil
    
    init(navBar: PixelNavBar?,
         @ViewBuilder content: () -> Content) {
        self.navBar = navBar
        self.content = content()
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            Color("AppBackground")
                .ignoresSafeArea()
            
            if content != nil {
                // MAIN CONTENT (no outer ScrollView)
                VStack() {
                    if navBar != nil {
                        // Reserve space for the fixed navbar
                        Spacer().frame(height: PixelNavBar.height)
                    }
                    content
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
            
            if navBar != nil {
                // FIXED NAVBAR (HUD)
                navBar
                    .zIndex(1)
            }
        }
    }
}
