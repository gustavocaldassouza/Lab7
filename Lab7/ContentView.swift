//
//  ContentView.swift
//  Lab7
//
//  Created by Gustavo Caldas de Souza on 2025-11-13.
//

import SwiftUI

struct ContentView: View {
    @State private var redValue: Double = 128
    @State private var greenValue: Double = 128
    @State private var blueValue: Double = 128
    @State private var showCopiedAlert = false
    
    var currentColor: Color {
        Color(
            red: redValue / 255,
            green: greenValue / 255,
            blue: blueValue / 255
        )
    }
    
    var hexString: String {
        String(
            format: "#%02X%02X%02X",
            Int(redValue),
            Int(greenValue),
            Int(blueValue)
        )
    }
    
    var rgbString: String {
        "RGB(\(Int(redValue)), \(Int(greenValue)), \(Int(blueValue)))"
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.1, green: 0.1, blue: 0.15), Color(red: 0.15, green: 0.15, blue: 0.2)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Logo and Title
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.red, Color.green, Color.blue],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 50, height: 50)
                        
                        Image(systemName: "paintpalette.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                    }
                    .shadow(color: .white.opacity(0.3), radius: 8)
                    
                    Text("Color Maker")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }
                .padding(.top, 20)
                .padding(.bottom, 15)
                
                VStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(currentColor)
                        .frame(height: 140)
                        .shadow(color: currentColor.opacity(0.5), radius: 15, x: 0, y: 8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.2), lineWidth: 2)
                        )
                    
                    VStack(spacing: 6) {
                        HStack {
                            Text(hexString)
                                .font(.system(size: 20, weight: .semibold, design: .monospaced))
                                .foregroundColor(.white)
                            
                            Button(action: {
                                copyToClipboard(hexString)
                            }) {
                                Image(systemName: "doc.on.doc.fill")
                                    .foregroundColor(.white.opacity(0.8))
                                    .font(.system(size: 16))
                            }
                        }
                        
                        Text(rgbString)
                            .font(.system(size: 12, weight: .medium, design: .monospaced))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal, 15)
                    .background(Color.black.opacity(0.2))
                    .cornerRadius(12)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
                
                VStack(spacing: 12) {
                    ColorSlider(
                        value: $redValue,
                        color: .red,
                        label: "Red",
                        icon: "r.circle.fill"
                    )
                    
                    ColorSlider(
                        value: $greenValue,
                        color: .green,
                        label: "Green",
                        icon: "g.circle.fill"
                    )
                    
                    ColorSlider(
                        value: $blueValue,
                        color: .blue,
                        label: "Blue",
                        icon: "b.circle.fill"
                    )
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
                
                HStack(spacing: 12) {
                    Button(action: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            redValue = Double.random(in: 0...255)
                            greenValue = Double.random(in: 0...255)
                            blueValue = Double.random(in: 0...255)
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: "dice.fill")
                            Text("Random")
                                .fontWeight(.semibold)
                        }
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            LinearGradient(
                                colors: [Color.pink.opacity(0.7), Color.orange.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                    }
                    
                    Button(action: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            redValue = 128
                            greenValue = 128
                            blueValue = 128
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: "arrow.clockwise")
                            Text("Reset")
                                .fontWeight(.semibold)
                        }
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            LinearGradient(
                                colors: [Color.purple.opacity(0.7), Color.blue.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 12)
                
                Button(action: {
                    openColorHex()
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "globe")
                        Text("Go to color-hex.com")
                            .fontWeight(.semibold)
                    }
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        LinearGradient(
                            colors: [Color.teal.opacity(0.7), Color.cyan.opacity(0.7)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
                
                Spacer(minLength: 0)
            }
            
            if showCopiedAlert {
                VStack {
                    Spacer()
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Text("Copied to clipboard!")
                            .fontWeight(.medium)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 10)
                    .padding(.bottom, 50)
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
    }
    
    func copyToClipboard(_ text: String) {
        #if os(iOS)
        UIPasteboard.general.string = text
        #elseif os(macOS)
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
        #endif
        
        withAnimation {
            showCopiedAlert = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            withAnimation {
                showCopiedAlert = false
            }
        }
    }
    
    func openColorHex() {
        let hexCode = hexString.replacingOccurrences(of: "#", with: "")
        if let url = URL(string: "https://www.color-hex.com/color/\(hexCode)") {
            #if os(iOS)
            UIApplication.shared.open(url)
            #elseif os(macOS)
            NSWorkspace.shared.open(url)
            #endif
        }
    }
}

// Custom Slider Component
struct ColorSlider: View {
    @Binding var value: Double
    let color: Color
    let label: String
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.system(size: 16))
                Text(label)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                Spacer()
                Text("\(Int(value))")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(width: 45)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(color.opacity(0.3))
                    .cornerRadius(6)
            }
            
            Slider(value: $value, in: 0...255, step: 1)
                .tint(color)
                .accentColor(color)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    ContentView()
}
