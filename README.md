# 🎮 Match Money Mania - Modern Gaming Tournament App

A beautifully redesigned Flutter app for gaming tournaments with a modern dark theme and premium UI/UX.

## ✨ Features

### 🎯 **Modern Design System**
- **Dark Theme** with purple accents (`#7B61FF`)
- **Custom Gradients** for cards and backgrounds
- **Google Fonts (Poppins)** for better typography
- **Consistent Spacing** and **Rounded Corners**
- **Subtle Shadows** and **Border Effects**

### 📱 **Redesigned Screens**

#### 🏆 **Tournaments Screen**
- Modern header with user greeting
- Horizontal scrolling tournament cards
- Prize amounts, participant counts, registration info
- Clean section headers with search/filter options

#### 📱 **Feed Screen**
- Social media-style feed layout
- Post cards with engagement metrics
- Floating action button for creating posts
- Comment previews and timestamps

#### 👥 **Clubs Screen**
- Joined clubs section with circular avatars
- Explore section with detailed club cards
- Member counts and trophy displays
- Join/share buttons with proper styling

#### 💰 **Wallet Screen**
- Beautiful gradient balance card
- Transaction history with status indicators
- Withdraw section with bank transfer option
- Modern card layouts with proper spacing

#### 🎮 **Profile Screen**
- User avatar with verification badge
- Statistics section (Games, Wins, Rating)
- Interactive rating graph with custom painter
- Achievements section with trophy icons

#### 🏅 **Leaderboard Screen**
- Top 3 players with crown/trend indicators
- Game filter tabs (All, PUBG, COD, Free Fire)
- Highlighted user position
- Modern player cards with rankings

#### 🎮 **Games Screen**
- Popular games carousel
- All games list with categories
- Player count displays
- Play buttons with gradient styling

## 🚀 **Getting Started**

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd match_money_mania_flutter
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🎨 **Design System**

### **Color Palette**
```dart
Primary: #7B61FF (Purple)
Secondary: #7BFFB0 (Mint Green)
Background: #181E2A (Dark Blue-Gray)
Surface: #232D3A (Card Background)
Success: #7BFFB0 (Green)
Warning: #FFB74D (Orange)
Error: #FF6B6B (Red)
Gold: #FFD700 (Gold)
```

### **Typography**
- **Font Family**: Poppins (Google Fonts)
- **Headings**: 700-900 weight
- **Body**: 400-600 weight
- **Captions**: 500 weight

### **Spacing System**
- **Small**: 8px, 12px
- **Medium**: 16px, 20px
- **Large**: 24px, 32px

### **Border Radius**
- **Small**: 8px, 12px
- **Medium**: 16px, 18px
- **Large**: 20px, 24px

## 🔧 **Technical Features**

### **Safe Image Loading**
- Custom `SafeImage` widget with fallback handling
- Graceful error handling for missing images
- Automatic fallback to placeholder with gradient background

### **Responsive Design**
- Works on different screen sizes
- Proper constraints and flexible layouts
- Mobile-first approach

### **Performance Optimized**
- Efficient widget rebuilding
- Optimized image loading
- Smooth animations and transitions

## 📁 **Project Structure**

```
lib/
├── main.dart                 # App entry point
├── theme.dart               # Theme configuration
├── screens/                 # App screens
│   ├── tournaments_screen.dart
│   ├── feed_screen.dart
│   ├── clubs_screen.dart
│   ├── wallet_screen.dart
│   ├── profile_screen.dart
│   ├── leaderboard_screen.dart
│   └── games_screen.dart
├── widgets/                 # Reusable widgets
│   ├── app_bottom_nav.dart
│   ├── safe_image.dart
│   └── shine_card.dart
└── assets/
    └── images/             # App images
```

## 🎯 **Navigation**

The app uses a modern bottom navigation with 4 main sections:
1. **Tournament** - Browse and join tournaments
2. **Feed** - Social gaming feed
3. **Club** - Gaming clubs and communities
4. **Games** - Available games

## 🔥 **Key Improvements**

✅ **Better Visual Hierarchy** with proper typography  
✅ **Modern Card Designs** with gradients and shadows  
✅ **Consistent Color Scheme** throughout the app  
✅ **Improved User Experience** with better spacing and layout  
✅ **Professional Gaming Aesthetic** matching modern designs  
✅ **Responsive Design** that works on different screen sizes  
✅ **Smooth Animations** and transitions  
✅ **Better Accessibility** with proper contrast ratios  

## 📱 **Screenshots**

The app features a premium gaming tournament platform design with:
- Dark theme with purple accents
- Modern card layouts with gradients
- Professional typography and spacing
- Smooth animations and transitions
- Responsive design for all screen sizes

## 🤝 **Contributing**

Feel free to contribute to this project by:
- Reporting bugs
- Suggesting new features
- Improving the design
- Adding new screens

## 📄 **License**

This project is licensed under the MIT License.

---

**Built with ❤️ using Flutter**
