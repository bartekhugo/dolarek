//
//  Typography.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

extension Font {
    
    static func condensedLight(_ size: CGFloat) -> Font {
        .custom("MessinaSans-CondensedLight", size: size)
    }

    static func condensedRegular(_ size: CGFloat) -> Font {
        .custom("MessinaSans-CondensedRegular", size: size)
    }
    
    static func condensedBold(_ size: CGFloat) -> Font {
        .custom("MessinaSans-CondensedBold", size: size)
    }
    
    static func condensedBlack(_ size: CGFloat) -> Font {
        .custom("MessinaSans-CondensedBlack", size: size)
    }
    
}
