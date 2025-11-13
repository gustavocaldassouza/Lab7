# 🎨 Color Maker

<p align="center">
  <img src="https://img.shields.io/badge/🎨-Color_Maker-FF6B6B?style=for-the-badge" alt="Color Maker Logo">
</p>

A modern, feature-rich SwiftUI app for creating and mixing custom colors using interactive RGB sliders. Perfect for designers, developers, and anyone who loves working with colors!

<p align="center">
  <img src="https://img.shields.io/badge/platform-iOS%20%7C%20macOS-lightgrey?style=flat-square" alt="Platform">
  <img src="https://img.shields.io/badge/Swift-5.9-orange?style=flat-square" alt="Swift">
  <img src="https://img.shields.io/badge/SwiftUI-3.0-blue?style=flat-square" alt="SwiftUI">
  <img src="https://img.shields.io/badge/license-MIT-green?style=flat-square" alt="License">
</p>

## ✨ Features

- 🎨 **Interactive RGB Sliders** - Precisely adjust Red, Green, and Blue values (0-255)
- 🖼️ **Live Color Preview** - See your color in real-time with a stunning card interface and glow effects
- 📋 **Copy to Clipboard** - One-tap copy for HEX color codes with visual feedback
- 🎲 **Random Color Generator** - Generate random colors instantly with the dice button
- 🔄 **Reset Function** - Quickly reset to default mid-gray color (128, 128, 128)
- 🌐 **Color-Hex Integration** - Open your current color on color-hex.com for detailed information
- 📱 **Compact Design** - Everything fits on one screen, no scrolling needed
- 🎨 **Custom App Icon** - Beautiful paint palette icon with RGB gradient background
- 🎭 **Modern UI** - Dark gradient background with glassmorphic cards and smooth animations
- ⚡ **Smooth Animations** - Fluid transitions and spring animations throughout

## 📱 What's Inside

The app features a clean, intuitive interface with:

- **App Logo** - Colorful paint palette icon with RGB gradient
- **Color Preview Card** - Large, rounded display with dynamic glow effects matching your color
- **Color Information** - HEX code (#RRGGBB) and RGB values with copy functionality
- **RGB Sliders** - Three beautifully designed sliders for Red, Green, and Blue channels
- **Action Buttons**:
  - 🎲 **Random** - Generate random colors
  - 🔄 **Reset** - Return to default gray
  - 🌐 **Go to color-hex.com** - Explore your color online

## Requirements

- iOS 15.0+ / macOS 12.0+
- Xcode 14.0+
- Swift 5.9+

## Installation

1. Clone this repository

```bash
git clone https://github.com/yourusername/color-maker.git
```

2. Open `Lab7.xcodeproj` in Xcode

3. Build and run the project (⌘R)

## 🚀 Usage

1. **Adjust Colors**: Drag the three sliders to control Red, Green, and Blue values (0-255)
2. **View Color Info**: See your color displayed in both HEX (#RRGGBB) and RGB formats
3. **Copy Color**: Tap the copy icon next to the HEX code to copy it to clipboard
4. **Generate Random**: Hit the Random button (🎲) to generate a random color combination
5. **Reset**: Tap the Reset button (🔄) to return all values to 128 (mid-gray)
6. **Explore Online**: Use "Go to color-hex.com" (🌐) to see detailed information about your color

## 📁 Code Structure

- **`ContentView.swift`** - Main view containing the color maker interface with:
  - State management for RGB values
  - Color preview and information display
  - Random color generation logic
  - Clipboard and URL handling
  - Animated feedback system
- **`ColorSlider`** - Custom reusable slider component for RGB values with icons and value badges

## 🎨 Customization

You can easily customize:

- **Initial color values** - Default: RGB(128, 128, 128)
- **Slider properties** - Step values, ranges, and appearance
- **UI styling** - Background gradients, button colors, corner radius
- **Animation parameters** - Spring response, damping, and timing
- **Color display** - Preview card size, shadow effects, and borders

## 🎯 Use Cases

- **Designers** - Quickly generate and test color combinations
- **Developers** - Get exact RGB and HEX values for your projects
- **Students** - Learn about RGB color mixing and color theory
- **Content Creators** - Find the perfect colors for your brand

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

Gustavo Caldas de Souza

## Acknowledgments

- Inspired by color picker tools and design applications
- Built with SwiftUI for modern iOS/macOS development
