//
//  MainView.swift
//  Pick-a-Pal
//
//  Created by Kelvin Ricafort on 12/16/26.
//

import SwiftUI

struct MainView: View {
    @State private var names: [String] = []
    @State private var nameToAdd = ""
    @State private var pickedName = ""
    @State private var shouldRemovePickedName = false
    
    // Stores the saved list of names
    @State private var savedNames: [String] = []
    
    var body: some View {
        VStack {
            VStack(spacing: 8) {
                Image(systemName: "person.3.sequence.fill")
                    .foregroundStyle(.tint)
                    .symbolRenderingMode(.hierarchical)
                Text("Pick-a-Pal")
            }
            .font(.title)
            .bold()
            
            Text(pickedName.isEmpty ? " " : pickedName)
                .font(.title2)
                .bold()
                .foregroundStyle(.tint)
            
            List {
                ForEach(names, id: \.description) { name in
                    Text(name)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            TextField("Add Name(s)", text: $nameToAdd)
                .autocorrectionDisabled()
                .onSubmit {
                    // Remove leading and trailing whitespace
                    let trimmedName = nameToAdd.trimmingCharacters(in: .whitespacesAndNewlines)
                    // Add only non-empty, unique names
                    if !trimmedName.isEmpty && !names.contains(trimmedName) {
                        names.append(trimmedName)
                    }
                    nameToAdd = ""
                }
            
            Divider()
            
            Toggle("Remove when picked", isOn: $shouldRemovePickedName)
            
            Button {
                if let randomName = names.randomElement() {
                    pickedName = randomName
                    
                    if shouldRemovePickedName {
                        names.removeAll { name in
                            return (name == randomName)
                        }
                    }
                } else {
                    pickedName = ""
                }
            } label: {
                Text("Pick Random Name")
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
            }
            .buttonStyle(.borderedProminent)
            .font(.title2)
            
            Divider()
            
            // Save and load buttons
            HStack {
                Button("Save List") {
                    savedNames = names
                }
                .buttonStyle(.bordered)
                
                Button("Load List") {
                    names = savedNames
                    pickedName = ""
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
    }
}

#Preview {
    MainView()
}
