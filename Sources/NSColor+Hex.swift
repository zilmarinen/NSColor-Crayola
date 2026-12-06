//
//  NSColor+Hex.swift
//  NSColor-Crayola
//
//  Created by Zack Brown on 06/12/2026.
//

import AppKit

public extension NSColor {
    
    /// Creates a color from a 6 digit hexadecimal string, e.g. `"#f4ed47"`.
    ///
    /// - Parameter hex: The hex value of the color, with or without a leading `#`.
    convenience init(hex: String) {
        
        var value = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        
        if value.hasPrefix("#") {
            value.removeFirst()
        }
        
        var rgbValue: UInt64 = 0
        Scanner(string: value).scanHexInt64(&rgbValue)
        
        self.init(red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
                  green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
                  blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
                  alpha: CGFloat(1.0))
    }
    
    /// Creates a color from a 6 digit hexadecimal string, e.g. `"#f4ed47"`.
    ///
    /// - Parameter hex: The hex value of the color, with or without a leading `#`.
    convenience init(_ hex: String) {
        
        self.init(hex: hex)
    }
}
