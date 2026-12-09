//
//  ScreenSize.swift
//  Alpharoo
//
//  Created by Mahardika Putra Wardhana on 18/06/25.
//

import Foundation
import SwiftUI

extension CGFloat {
    static var screenWidth: CGFloat {
        UIScreen.main.bounds.width
    }

    static var screenHeight: CGFloat {
        UIScreen.main.bounds.height
    }
}
