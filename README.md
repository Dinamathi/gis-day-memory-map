# 🌍 GIS Day Memory Map

An interactive web application that lets people from around the world share memories and photos pinned to their locations on a map.

---

## 📋 Project Overview

**GIS Day Memory Map** is a real-time, collaborative mapping application where users can:
- 📍 Pin memories to specific locations on an interactive map
- 🏙️ View latest memories in a live dashboard with auto-scrolling carousel
- 📸 Upload optional photos with memories (auto-compressed 10x)
- 🌍 See memories from people worldwide in real-time
- 📊 View statistics (total memories, countries, cities, top contributors)

---

## 🎯 Key Features

### **Map Interface (index.html)**
- Interactive Leaflet map showing all memories as location markers
- Click marker to view memory details with photo (if available)
- Form to add new memory: name, message, location, optional photo
- Photo upload: Max 10 MB per file (auto-compressed 10x for storage)
- **One photo per person:** Reminder in form label (backend can enforce)
- Photo preview before submission
- Consent checkbox: "I consent to share this memory publicly"
- Auto-approval: Photos display immediately on submission
- Mobile responsive design with touch-friendly inputs
- Screenshot prevention: disabled keyboard shortcuts, right-click menu, text selection

### **Dashboard (messages.html)**
- **Latest Memories Carousel:** Auto-scrolling messages with photos
- **Top 5 Cities:** Shows which cities have the most memories
- **Statistics:** Total memories, countries, cities, top country
- **Real-time Updates:** Dashboard refreshes every 30 seconds
- **Auto-scroll:** Begins when 5+ memories exist (60-second cycle)
- **Photo Display:** 
  - Desktop: Photo (120×100px) beside message text
  - Mobile: Photo (full-width) above message text, multiple items visible
- **Accessibility:** Scroll pauses on hover
- **Mobile Optimized:** Shows multiple carousel items, touch-friendly, responsive

### **Security & Privacy**
- User consent checkbox required before sharing
- Screenshot prevention (disable Print Screen, Ctrl+Shift+S, context menu, F12)
- Note: OS-level screenshots cannot be prevented from browser
- RLS (Row Level Security) policies in Supabase restrict data access

## 📱 Mobile Compatibility

The application is **fully optimized for mobile browsers**:

### **Responsive Design**
- **Desktop (>768px):** Photo beside text, full carousel visible
- **Tablet (768px):** Optimized layout, multiple carousel items
- **Mobile (<480px):** Vertical layout, touch-friendly, full-width content

### **Mobile Features**
✅ Touch-friendly buttons (44px minimum height)
✅ Auto-sized form inputs (16px for iOS zoom prevention)
✅ Photos at top of message on mobile (full-width)
✅ Multiple carousel items visible on mobile screens
✅ Optimized photo sizes for mobile bandwidth
✅ Responsive map (40-50vh height)
✅ Screenshot prevention enabled on mobile

### **Photo Upload on Mobile**
✅ File size: Up to 50 MB (handles high-res camera photos)
✅ Adaptive compression: Auto-detects phone specs (720px-1024px)
✅ Quality: Auto-adjusted (55-70% based on image size)
✅ Final size: 100-200 KB typical for phone photos
✅ Format: Tries WebP first (better compression), falls back to JPEG
✅ Instant preview before submission
✅ One photo per person limit
✅ Visible immediately after upload

### **Dashboard on Mobile**
✅ Carousel shows multiple memories (compact layout)
✅ Auto-refresh every 30 seconds
✅ Auto-scroll starts at 5+ memories
✅ Pause scroll by tapping (on hover)
✅ All stats visible and readable

```
gis-day-memory-map/
├── index.html                    # Main map interface
├── messages.html                 # Dashboard with latest memories
├── qr-generator.html            # QR code generator utility
├── supabase-policies.sql        # RLS (Row Level Security) policies
├── migrations-add-photo-support.sql  # Database migration for photo feature
├── BACKUP_AND_CLEAR_QUERY.sql   # SQL scripts for data management
└── README.md                     # This file
```

---

## 🗄️ Database Schema

**Table: `memories`**
| Column | Type | Description |
|--------|------|-------------|
| id | UUID | Unique identifier |
| name | TEXT | Person's name |
| message | TEXT | Memory text |
| place_name | TEXT | Location (city, country) |
| latitude | FLOAT | Map latitude |
| longitude | FLOAT | Map longitude |
| photo_data | TEXT | Base64-encoded photo |
| photo_approved | BOOLEAN | Auto-approved on submission |
| user_consents_sharing | BOOLEAN | User consent checkbox |
| timestamp | TIMESTAMP | When memory was added |
| approved_at | TIMESTAMP | When photo was approved |

---

## 🚀 Setup & Deployment

### **1. Prerequisites**
- Supabase project (free tier works)
- Web hosting or local server

### **2. Database Setup**
1. Create Supabase project
2. Run `supabase-policies.sql` in SQL Editor (enable RLS)
3. Run `migrations-add-photo-support.sql` in SQL Editor (add photo columns)

### **3. Configure API Keys**
In `index.html` and `messages.html`, update:
```javascript
const SUPABASE_URL = 'your-project-url';
const SUPABASE_ANON_KEY = 'your-anon-key';
```

### **4. Deploy Files**
Upload all `.html` files to your web server

### **5. Test**
- Visit `index.html` - add a memory with photo
- Visit `messages.html` - verify photo appears in carousel
- Check map on `index.html` - verify marker appears

---

## 📱 Features Breakdown

### **Photo Upload**
- Max file size: 50 MB original (handles all phone cameras)
- **Adaptive compression:**
  - 9MP phones (2268×4032): Compress to 720px, 70% quality
  - Standard phones: Compress to 800px, 60% quality  
  - Large images: Compress to 1024px, 55% quality
- Storage: Base64 encoded in database (~100-150 KB typical)
- Format: Tries WebP first (better compression), falls back to JPEG
- Display: Shows in map popup AND dashboard carousel
- Privacy: Only shown if user consents & photo_approved = TRUE
- One photo per person: Enforced at application level (UI reminder)
- Auto-approved: Photos display immediately on submission

### **Dashboard Auto-Scroll**
- **1 memory:** Static display (no scroll)
- **2+ memories:** Continuous auto-scroll (60-second cycle)
- **Hover:** Pauses scroll
- **Refresh:** Every 30 seconds for new data

### **Real-time Updates**
- Supabase `postgres_changes` subscription for instant updates
- Periodic refresh every 30 seconds as backup

### **Screenshot Prevention**
Blocked shortcuts:
- PrintScreen
- Ctrl+Shift+S (Windows screenshot)
- Cmd+Shift+3, Cmd+Shift+4 (Mac screenshot)
- Ctrl+P / Cmd+P (Print)
- F12 (Developer Tools)
- Ctrl+Shift+I (Developer Tools)
- Right-click context menu
- Text selection (user-select: none)

**Note:** OS-level screenshot tools (Print Screen button, screen capture apps) cannot be blocked from browser - this is a browser security limitation.

---

## 🔄 Data Management

### **Backup Memories**
```sql
CREATE TABLE memories_backup AS SELECT * FROM memories;
```

### **Clear All Records** (Keeps table structure)
```sql
DELETE FROM memories;
```

### **Restore from Backup**
```sql
INSERT INTO memories SELECT * FROM memories_backup;
```

### **Delete Backup Table**
```sql
DROP TABLE memories_backup;
```

---

## 🎨 Customization

### **Change Map Center**
In `index.html`, find `L.map()`:
```javascript
const map = L.map('map').setView([40, 0], 2);  // [latitude, longitude, zoom]
```

### **Change Carousel Speed**
In `messages.html`, CSS:
```css
.message-track { animation: scroll-rail 60s linear infinite; }  /* 60s = speed */
```

### **Adjust Photo Size**
In `messages.html`, CSS:
```css
.message-item-photo { width: 120px; height: 100px; }  /* Desktop size */
@media (max-width: 768px) {
  .message-item-photo { width: 100%; height: 140px; }  /* Mobile size */
}
```

---

## 🐛 Troubleshooting

### **Photo Upload Issues**

**❌ Photo not compressing/uploading?**
- Check browser console (F12 → Console tab)
- Look for error messages (file read error, image load error, etc.)
- Try a different image file
- Ensure file is actual image (JPEG/PNG/WebP)
- Check file size is under 50 MB

**Console debugging tips:**
- Look for log message: `Image compressed successfully: {...}`
- If not found, compression failed - check error message
- Error "Failed to load image" → Image corrupted or invalid format
- Error "Failed to get canvas context" → Browser compatibility issue

**❌ Photo uploads but doesn't appear?**
- Hard refresh browser: `Ctrl+Shift+R` (Windows) or `Cmd+Shift+R` (Mac)
- Check Supabase - verify `photo_data` column has content
- Verify `photo_approved = TRUE` in database
- Verify `user_consents_sharing = TRUE` in database
- Check dashboard 30-second refresh shows photo

**❌ Image quality is poor?**
- Quality settings are adaptive based on image size:
  - 9MP phones (2268×4032): Compress to 720px @ 70% quality
  - Standard phones: Compress to 800px @ 60% quality
  - Large images: Compress to 1024px @ 55% quality
- Expected result: 100-150 KB for typical phone photos

### **Map Display Issues**

**400 Error When Uploading Photos**
- Run `SETUP.sql` migration first (adds photo columns)
- Check Supabase table has: `photo_data`, `photo_approved`, `user_consents_sharing`

**No Memories Show on Map**
- Run `SETUP.sql` to enable RLS (Row Level Security)
- Check Supabase `memories` table has data
- Hard refresh browser (Ctrl+Shift+R)
- Check browser console for Supabase connection errors

**Photos Don't Display in Popups**
- Verify `photo_data` column is not NULL
- Verify `photo_approved = TRUE` in database
- Verify photo size (Base64 string, 100-250 KB typical)
- Check browser console for image loading errors

### **Dashboard Issues**

**Dashboard Not Updating**
- Check browser console for errors
- Verify Supabase connection (look for `postgres_changes` logs)
- Try hard refresh (Ctrl+Shift+R)
- Check 30-second auto-refresh is working

**Carousel Only Shows 1 Memory**
- Carousel shows all memories below 2 items (no scroll)
- Carousel auto-scrolls when 2+ memories exist
- If not scrolling at 2+, check browser console for CSS animation errors

---

## 📊 Statistics Tracked

- **Total Memories:** Count of all submissions
- **Countries:** Unique country count
- **Cities:** Unique city count
- **Top Country:** Country with most memories
- **Top 5 Cities:** Cities with most memories (shown as badges)

---

## 🔐 Security Notes

- **RLS Enabled:** Row Level Security policies restrict access
- **Anonymous Access:** Public anon key only allows read & insert
- **No Update/Delete:** Users cannot modify or delete others' memories
- **Photo Privacy:** Requires explicit user consent before sharing
- **Screenshot Prevention:** Client-side only (not OS-level protection)

---

## 💡 Tips

- **QR Code:** Use `qr-generator.html` to create shareable QR code linking to map
- **Mobile First:** Design is fully responsive (tested at 768px breakpoint)
- **Performance:** Photos compressed 15-20x before upload (saves database space)
- **Storage:** 200 photos @ 100-150 KB = 20-30 MB (free tier has 500 MB available)
- **Typical Photo:** 9MP phone photo (~102 KB) → compresses to ~100 KB (minimal change)

---

## 📞 Support

For issues or questions:
1. Check troubleshooting section above
2. Review Supabase SQL logs
3. Check browser console for errors (F12 → Console tab)
4. Verify all API keys are correct

---

**Last Updated:** November 2026 | GIS Day Memory Map v1.0
