//
//  Otrivia_RodrigoApp.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 09/07/25.
//

import SwiftUI

@main
struct Otrivia_RodrigoApp: App {
    
    init(){
        registerCustomFonts()
    }
    
    var body: some Scene {
        WindowGroup {
            WelcomeView()
        }
    }
    
    func registerCustomFonts(){
        let fontNames = ["HankenGroteskBlack","HankenGroteskBold","HankenGroteskSemiBold","HankenGroteskRegular"]
        for name in fontNames {
            if let fontURL = Bundle.main.url(forResource: name, withExtension: "ttf") {
                CTFontManagerRegisterFontsForURL(fontURL as CFURL, .process, nil)
            } else {
                print("Font \(name) not found.")
            }
        }
    }
    
}
