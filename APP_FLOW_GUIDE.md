# 📱 Travel App - Visual Flow Diagram

## App Navigation Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                         APP LAUNCH                                │
│                    (Splash Screen - 2 sec)                        │
│                  🛫 Travel App Logo + Animation                   │
└────────────────────────────┬─────────────────────────────────────┘
                             │
                    ┌────────▼────────┐
                    │  Check Session  │
                    └────────┬────────┘
                             │
                ┌────────────┴────────────┐
                │                         │
          ┌─────▼──────┐          ┌──────▼──────┐
          │  Logged In │          │ Not Logged  │
          │            │          │     In      │
          └─────┬──────┘          └──────┬──────┘
                │                        │
                │                        │
    ┌───────────▼──────────┐   ┌────────▼──────────┐
    │                      │   │                   │
    │    HOME PAGE         │   │   LOGIN PAGE      │
    │                      │   │                   │
    │  ┌───────────────┐   │   │  ┌─────────────┐ │
    │  │ Welcome User! │   │   │  │   Email     │ │
    │  └───────────────┘   │   │  └─────────────┘ │
    │                      │   │  ┌─────────────┐ │
    │  ┌────┐  ┌────┐     │   │  │  Password   │ │
    │  │🌍  │  │🏨  │     │   │  └─────────────┘ │
    │  └────┘  └────┘     │   │                   │
    │  Explore Hotels     │   │  ┌─────────────┐ │
    │                      │   │  │   LOGIN     │ │
    │  ┌────┐  ┌────┐     │   │  └─────────────┘ │
    │  │🍽  │  │🗺  │     │   │                   │
    │  └────┘  └────┘     │   │  Forgot Password? │
    │  Restaurants Map    │   │     Register      │
    │                      │   │                   │
    │  [Logout Button]     │   └────────┬──────────┘
    │                      │            │
    └──────────┬───────────┘            │
               │                 ┌──────┴───────┐
               │                 │              │
               │          ┌──────▼────────┐ ┌──▼──────────┐
               │          │               │ │             │
               │          │ REGISTER PAGE │ │ RESET PWD   │
               │          │               │ │    PAGE     │
               │          │ ┌──────────┐  │ │             │
               │          │ │Full Name │  │ │ ┌────────┐  │
               │          │ └──────────┘  │ │ │ Email  │  │
               │          │ ┌──────────┐  │ │ └────────┘  │
               │          │ │  Email   │  │ │             │
               │          │ └──────────┘  │ │ Send Token  │
               │          │ ┌──────────┐  │ │             │
               │          │ │  Phone   │  │ │ ┌────────┐  │
               │          │ └──────────┘  │ │ │ Token  │  │
               │          │ ┌──────────┐  │ │ └────────┘  │
               │          │ │ Password │  │ │ ┌────────┐  │
               │          │ └──────────┘  │ │ │New Pwd │  │
               │          │ ┌──────────┐  │ │ └────────┘  │
               │          │ │ Confirm  │  │ │             │
               │          │ └──────────┘  │ │ Reset Pwd   │
               │          │               │ │             │
               │          │  ┌─────────┐  │ └──────┬──────┘
               │          │  │REGISTER │  │        │
               │          │  └─────────┘  │        │
               │          │               │        │
               │          └───────┬───────┘        │
               │                  │                │
               │                  └────────┬───────┘
               │                           │
               └───────────────────────────┘
```

## Screen Descriptions

### 🎬 Splash Screen
```
┌─────────────────────────┐
│                         │
│                         │
│      ┌─────────┐        │
│      │  ✈️      │        │
│      │ Flight  │        │
│      └─────────┘        │
│                         │
│    Travel App           │
│  Explore the world      │
│                         │
│      ⊙ Loading...       │
│                         │
└─────────────────────────┘
```

### 🔐 Login Page
```
┌─────────────────────────┐
│  🎨 Blue → Purple       │
├─────────────────────────┤
│                         │
│      ┌─────────┐        │
│      │  ✈️      │        │
│      └─────────┘        │
│                         │
│     Travel App          │
│ Explore the world...    │
│                         │
│  ┌──────────────────┐   │
│  │  Welcome Back!   │   │
│  │                  │   │
│  │  📧 Email        │   │
│  │  [_____________] │   │
│  │                  │   │
│  │  🔒 Password     │   │
│  │  [_____________] │   │
│  │                  │   │
│  │  Forgot Pwd? →   │   │
│  │                  │   │
│  │  ┌──────────┐    │   │
│  │  │  Login   │    │   │
│  │  └──────────┘    │   │
│  │                  │   │
│  │  Register →      │   │
│  └──────────────────┘   │
│                         │
└─────────────────────────┘
```

### 📝 Register Page
```
┌─────────────────────────┐
│  🎨 Purple → Blue       │
│  ← Back                 │
├─────────────────────────┤
│                         │
│   Create Account        │
│   Sign up to start      │
│                         │
│  ┌──────────────────┐   │
│  │ 👤 Full Name     │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │ 📧 Email         │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │ 📱 Phone (opt)   │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │ 🔒 Password      │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │ 🔒 Confirm       │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │  ┌──────────┐    │   │
│  │  │ REGISTER │    │   │
│  │  └──────────┘    │   │
│  │                  │   │
│  │  ← Login         │   │
│  └──────────────────┘   │
│                         │
└─────────────────────────┘
```

### 🔄 Reset Password Page
```
┌─────────────────────────┐
│  🎨 Orange → Red        │
│  ← Back                 │
├─────────────────────────┤
│                         │
│      ┌─────────┐        │
│      │  🔐     │        │
│      └─────────┘        │
│                         │
│   Reset Password        │
│   Enter your email      │
│                         │
│  ┌──────────────────┐   │
│  │ 📧 Email         │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │  ┌──────────┐    │   │
│  │  │Send Token│    │   │
│  │  └──────────┘    │   │
│  │                  │   │
│  │ After token:     │   │
│  │                  │   │
│  │ 🔑 Token         │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │ 🔒 New Password  │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │ 🔒 Confirm       │   │
│  │ [_____________]  │   │
│  │                  │   │
│  │  ┌──────────┐    │   │
│  │  │  Reset   │    │   │
│  │  └──────────┘    │   │
│  └──────────────────┘   │
│                         │
└─────────────────────────┘
```

### 🏠 Home Page
```
┌─────────────────────────┐
│  🎨 Blue → Purple       │
├─────────────────────────┤
│  ┌───┐ Welcome back,    │
│  │👤 │ John Doe     🚪  │
│  └───┘                  │
├─────────────────────────┤
│  ┌──────────────────┐   │
│  │                  │   │
│  │      ✈️          │   │
│  │   Travel App     │   │
│  │ Your adventure   │   │
│  │  starts here!    │   │
│  │                  │   │
│  │  ┌────┐  ┌────┐  │   │
│  │  │ 🌍 │  │ 🏨 │  │   │
│  │  │Exp │  │Hot │  │   │
│  │  └────┘  └────┘  │   │
│  │                  │   │
│  │  ┌────┐  ┌────┐  │   │
│  │  │ 🍽 │  │ 🗺 │  │   │
│  │  │Res │  │Map │  │   │
│  │  └────┘  └────┘  │   │
│  │                  │   │
│  │  ┌────────────┐  │   │
│  │  │📧 email@   │  │   │
│  │  └────────────┘  │   │
│  └──────────────────┘   │
│                         │
└─────────────────────────┘
```

## Feature Matrix

| Feature | Status | Description |
|---------|--------|-------------|
| Registration | ✅ | Create new account with validation |
| Login | ✅ | Authenticate with email/password |
| Logout | ✅ | Clear session and return to login |
| Password Reset | ✅ | Token-based reset system |
| Session Persist | ✅ | Stay logged in across restarts |
| Password Hash | ✅ | SHA-256 encryption |
| Email Validation | ✅ | RegEx pattern checking |
| Form Validation | ✅ | Real-time input validation |
| Animations | ✅ | Smooth fade and slide effects |
| Gradients | ✅ | Beautiful color transitions |
| Custom Fonts | ✅ | Google Fonts (Poppins) |
| SQLite DB | ✅ | Local data storage |
| Error Handling | ✅ | User-friendly messages |
| Loading States | ✅ | Progress indicators |

## Database Operations

```
USER REGISTRATION FLOW:
┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐
│ Fill     │ -> │ Validate │ -> │ Hash     │ -> │ Save to  │
│ Form     │    │ Input    │    │ Password │    │ Database │
└──────────┘    └──────────┘    └──────────┘    └──────────┘

LOGIN FLOW:
┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐
│ Enter    │ -> │ Hash     │ -> │ Compare  │ -> │ Create   │
│ Creds    │    │ Password │    │ in DB    │    │ Session  │
└──────────┘    └──────────┘    └──────────┘    └──────────┘

PASSWORD RESET FLOW:
┌──────────┐    ┌──────────┐    ┌──────────┐    ┌──────────┐
│ Enter    │ -> │ Generate │ -> │ Enter    │ -> │ Update   │
│ Email    │    │ Token    │    │ Token    │    │ Password │
└──────────┘    └──────────┘    └──────────┘    └──────────┘
```

## Color Palette

```
LOGIN PAGE:
  Primary:   #42A5F5 (Blue 400)
  Secondary: #AB47BC (Purple 400)
  
REGISTER PAGE:
  Primary:   #AB47BC (Purple 400)
  Secondary: #42A5F5 (Blue 400)
  
FORGOT PASSWORD:
  Primary:   #FFA726 (Orange 400)
  Secondary: #EF5350 (Red 400)
  
HOME PAGE:
  Primary:   #90CAF9 (Blue 300)
  Secondary: #CE93D8 (Purple 300)
  
ACCENTS:
  Success:   #66BB6A (Green)
  Error:     #EF5350 (Red)
  Warning:   #FFA726 (Orange)
  Info:      #42A5F5 (Blue)
```

## Animation Timeline

```
SPLASH SCREEN (0-2 seconds):
  0.0s: Fade in logo
  0.5s: Show app name
  1.0s: Loading spinner
  2.0s: Navigate to Login/Home

LOGIN PAGE (600ms):
  0ms:   Start
  200ms: Logo fades in (down)
  400ms: Title appears
  600ms: Form card slides up

HOME PAGE (1000ms):
  0ms:   Start
  200ms: Header fades in (down)
  400ms: Content card appears
  600ms: Feature cards animate (left/right)
  800ms: Email card slides up
```

---

**🎨 Design Philosophy:**
- Clean and modern interface
- Consistent color schemes
- Smooth animations
- Intuitive navigation
- User-friendly error messages
- Professional appearance

**✨ User Experience:**
- Fast loading times
- Instant feedback
- Clear call-to-actions
- Helpful validation messages
- Confirmation dialogs
- Session persistence

