# 🎨 Animation & Enhancement Showcase

## Scroll Reveal Animations

### Fade Up (Most Common)
Used for: Headings, sections, cards
```
Before: Element is invisible (opacity: 0, translateY: 30px)
After:  Element fades in and slides up to final position
```

**Examples:**
- Homepage hero content
- Section headings
- Facility cards
- Campus cards

### Fade Left/Right
Used for: Two-column layouts
```
Left:  Content slides in from left
Right: Content slides in from right
```

**Examples:**
- About page: Text (left) + Image (right)
- Contact page: Two info cards

### Scale In
Used for: Grid items, images
```
Before: Element is small (scale: 0.92) and invisible
After:  Element grows to full size while fading in
```

**Examples:**
- Leadership team cards
- Gallery images
- Campus photos

### Staggered Animations
Used for: Grids and lists
```
Item 1: Appears at 0.1s
Item 2: Appears at 0.2s
Item 3: Appears at 0.3s
...creates a cascading effect
```

**Examples:**
- Facility cards (6 items)
- Gallery images (multiple items)
- Leadership team (4 people)

## Hover Effects

### Card Lift
```css
Normal:  box-shadow: 0 12px 36px rgba(16,42,67,0.035)
Hover:   transform: translateY(-6px)
         box-shadow: 0 20px 48px rgba(16,42,67,0.094)
```

**Used on:**
- All `.card` elements
- Facility cards
- Campus cards
- Leadership cards

### Image Zoom
```css
Normal:  transform: scale(1)
Hover:   transform: scale(1.05) or scale(1.1)
```

**Used on:**
- Hero image
- Campus images
- Gallery images
- Facility images

### Button Effects

#### Lift Effect
```css
Normal:  transform: translateY(0)
Hover:   transform: translateY(-2px)
         box-shadow increases
```

#### Ripple Effect
```css
Click: Circular wave expands from click point
       (White semi-transparent circle grows)
```

**Used on:**
- All `.btn` elements
- Primary buttons
- Light buttons

### Navigation Underline
```css
Normal:  ::after width: 0
Hover:   ::after width: 100%
         (Blue line slides in from left)
```

**Used on:**
- All `.nav-link` elements
- Header navigation

### Shine Effect
```css
Hover: Diagonal light sweep across card
       (Subtle white gradient moves left to right)
```

**Used on:**
- Cards with images
- Gallery items

## Mobile Menu Animations

### Menu Open/Close
```
Open:  opacity 0→1, visibility hidden→visible
Close: opacity 1→0, visibility visible→hidden
Duration: 300ms
```

### Link Stagger
```
Link 1: Slides in at 0s
Link 2: Slides in at 0.05s
Link 3: Slides in at 0.1s
...creates cascading effect
```

### Hamburger Icon
```
Menu:    Three horizontal lines (☰)
Close:   X shape (✕)
Transition: Smooth rotation
```

## Page Transitions

### Initial Load
```
1. Page starts loading
2. Loading spinner appears (blue spinning circle)
3. Content fades in (opacity 0→1)
4. Spinner disappears
Duration: ~300ms
```

### Scroll Behavior
```
Smooth scrolling enabled globally
All anchor links scroll smoothly
```

## Form Animations

### Input Focus
```css
Normal:  border: 1px solid #e2e8f0
Focus:   border-color: #1769aa
         box-shadow: 0 0 0 3px rgba(23,105,170,0.2)
```

### Submit Button States
```
Normal:   Full opacity, clickable
Loading:  50% opacity, not-clickable, text changes
Success:  Green background with checkmark icon
Error:    Red background with alert icon
```

## Specific Page Animations

### Homepage

#### Hero Section
1. Eyebrow text: Fade down (0s)
2. Heading: Fade left (0.1s)
3. Description: Fade left (0.2s)
4. Buttons: Fade left (0.3s)
5. Stats: Fade left (0.4s)
6. Hero image: Fade right (0.2s)

#### Welcome Section
- Text content: Fade left
- Image: Fade right
- Both appear simultaneously

#### Campus Cards
- Card 1: Fade up (0s)
- Card 2: Fade up (0.15s)
- Images zoom on hover

#### Facilities Grid
- Cards appear in staggered sequence
- Each card: 0.1s delay
- Images zoom on hover

### About Page

#### Header
- Eyebrow + Title: Fade up together

#### Content Section
- Text: Fade left
- Image: Fade right

#### Leadership Grid
- Cards appear in staggered sequence
- Each card scales in
- Images zoom on hover

### Admissions Page

#### Form
- Entire form: Fade up
- Inputs have focus animations
- Submit button has loading state
- Success/error messages fade in with icons

### Gallery Page

#### Image Grid
- Images appear in staggered sequence
- Each image: 0.05s delay (max 0.5s)
- Scale in animation
- Images zoom on hover

### Campuses Page

#### Campus Cards
- Cards fade up in sequence
- Images zoom on hover
- "View gallery" links animate

### Contact Page

#### Info Cards
- Card 1: Fade left
- Card 2: Fade right
- Icons appear with text
- Email link has animated arrow

## Color Transitions

### Navigation Links
```css
Normal:  color: #334155 (slate)
Hover:   color: #1769aa (blue)
```

### Footer Links
```css
Normal:  color: #cbd5e1 (slate-300)
Hover:   color: #ffffff (white)
```

## Timing Functions

All animations use smooth easing:
```css
cubic-bezier(0.4, 0, 0.2, 1)
```

This provides:
- Natural acceleration
- Smooth deceleration
- Professional feel

## Duration Guide

- **Fast**: 200-300ms (hover effects, color changes)
- **Medium**: 400-600ms (fade animations, transforms)
- **Slow**: 800ms (scroll reveal, page transitions)

## Performance Notes

- All animations use CSS transforms (GPU-accelerated)
- No layout thrashing
- Intersection Observer for scroll detection
- One-time animations (don't repeat)
- Minimal JavaScript

## Accessibility

- Animations respect `prefers-reduced-motion`
- Users can disable animations in OS settings
- No animations are essential for functionality
- All content remains accessible

## Browser Support

- ✅ Chrome/Edge (latest)
- ✅ Firefox (latest)
- ✅ Safari (latest)
- ✅ Mobile browsers (iOS Safari, Chrome Mobile)

---

**Result: A polished, professional website with smooth, delightful animations!** ✨
