//
//  Input Field.swift
//  MovieStreamingApp
//
//  Created by mohamed awadin7 on 03/05/2026.
//

import SwiftUI

enum InputState {
    case inactive
    case active
    case filled
}

struct InputStyle {
    
    static let borderInactive = Color.gray.opacity(0.3)
    static let borderActive = Color(red: 104/255, green: 92/255, blue: 240/255)
    
    static let background = Color.white
    static let text = Color.black
    
    static let placeholder = Color.gray
}
struct CustomTextField: View {
    
    var title: String
    var placeholder: String
    
    @Binding var text: String
    
    @FocusState private var isFocused: Bool
    
    private var state: InputState {
        if isFocused {
            return .active
        } else if !text.isEmpty {
            return .filled
        } else {
            return .inactive
        }
    }
    
    var borderColor: Color {
        switch state {
        case .inactive:
            return InputStyle.borderInactive
        case .active:
            return InputStyle.borderActive
        case .filled:
            return InputStyle.borderInactive
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            
            TextField(placeholder, text: $text)
                .focused($isFocused)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(InputStyle.background)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(borderColor, lineWidth: 1.5)
                )
                .animation(.easeInOut(duration: 0.2), value: state)
        }
    }
}

struct PasswordField: View {
    
    var title: String
    @Binding var password: String
    
    @State private var isSecure = true
    @FocusState private var isFocused: Bool
    
    private var state: InputState {
        if isFocused {
            return .active
        } else if !password.isEmpty {
            return .filled
        } else {
            return .inactive
        }
    }
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 6) {
            
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            
            HStack {
                if isSecure {
                    SecureField("Password", text: $password)
                        .focused($isFocused)
                } else {
                    TextField("Password", text: $password)
                        .focused($isFocused)
                }
                
                Button {
                    isSecure.toggle()
                } label: {
                    Image(systemName: isSecure ? "eye.slash" : "eye")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(state == .active ?
                            InputStyle.borderActive :
                            InputStyle.borderInactive, lineWidth: 1.5)
            )
        }
    }
}
struct SearchField: View {
    
    @Binding var text: String
    @FocusState private var isFocused: Bool
    
    var body: some View {
        
        HStack {
            Image(systemName: "magnifyingglass")
            
            TextField("Search...", text: $text)
                .focused($isFocused)
            
            Image(systemName: "slider.horizontal.3")
        }
        .padding()
        .overlay(
            RoundedRectangle(cornerRadius: 999)
                .stroke(isFocused ?
                        InputStyle.borderActive :
                        InputStyle.borderInactive, lineWidth: 1.5)
        )
    }
}


struct CustomTextArea: View {
    
    var title: String
    @Binding var text: String
    
    @FocusState private var isFocused: Bool
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 6) {
            
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            
            TextEditor(text: $text)
                .focused($isFocused)
                .frame(height: 120)
                .padding(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isFocused ?
                                InputStyle.borderActive :
                                InputStyle.borderInactive, lineWidth: 1.5)
                )
        }
    }
}


