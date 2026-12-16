//
//  MainView.swift
//  Pick-a-Pal
//
//  Created by Kelvin Ricafort on 12/16/26.
//

import SwiftUI

struct MainView: View {
    @State private var names: [String] = ["Elisha", "Andre", "Jasmine", "Po-Chun"]
    
    var body: some View {
        VStack {
            List {
                ForEach(names, id: \.description) { name in
                    Text(name)
                }
            }
        }
        .padding()
    }
}

#Preview {
    MainView()
}
