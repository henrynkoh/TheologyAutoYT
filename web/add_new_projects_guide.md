# How to Add New Projects to Master Project Hub

## 🚀 **Quick Guide: Adding New Projects**

### 📍 **Where to Edit:**
1. **Open**: `master_hub.html` in any text editor
2. **Find**: The `projects` array (around line 273)
3. **Look for**: `projects: [` - this is where all project data is stored

### 📝 **Step-by-Step Instructions:**

#### **Step 1: Open the File**
```bash
# Open in your preferred editor
open master_hub.html
# or
code master_hub.html
# or
nano master_hub.html
```

#### **Step 2: Find the Projects Array**
Look for this section in the JavaScript:
```javascript
projects: [
    {
        id: 'theology',
        title: 'TheologyAutoYT',
        // ... existing projects
    },
    // ADD NEW PROJECTS HERE
]
```

#### **Step 3: Add Your New Project**
Add a new project object before the closing `]`:

```javascript
{
    id: 'your-project-id',
    title: 'Your Project Name',
    category: 'Project Category',
    description: 'What your project does and its purpose.',
    status: 'Complete', // or 'In Progress'
    progress: 85, // 0-100 percentage
    color: 'bg-orange-500', // Color for icon background
    icon: 'fas fa-rocket', // Font Awesome icon
    url: 'file:///path/to/your/project.html',
    features: ['Key Feature 1', 'Key Feature 2', 'Key Feature 3'],
    techStack: ['Technology 1', 'Technology 2', 'Technology 3'],
    files: '20+',
    lastUpdated: 'Today',
    size: '3.2MB'
},
```

### 🎨 **Available Colors:**
- `bg-blue-500` (Blue)
- `bg-green-500` (Green)
- `bg-purple-500` (Purple)
- `bg-yellow-500` (Yellow)
- `bg-red-500` (Red)
- `bg-indigo-500` (Indigo)
- `bg-teal-500` (Teal)
- `bg-orange-500` (Orange)
- `bg-pink-500` (Pink)
- `bg-gray-500` (Gray)

### 🔧 **Available Icons:**
- `fas fa-star` (Star)
- `fas fa-rocket` (Rocket)
- `fas fa-code` (Code)
- `fas fa-database` (Database)
- `fas fa-mobile-alt` (Mobile)
- `fas fa-globe` (Globe)
- `fas fa-shield-alt` (Shield)
- `fas fa-lightbulb` (Lightbulb)
- `fas fa-cog` (Settings)
- `fas fa-chart-pie` (Chart)
- `fas fa-users` (Users)
- `fas fa-lock` (Lock)
- `fas fa-unlock` (Unlock)
- `fas fa-download` (Download)
- `fas fa-upload` (Upload)

### 📋 **Example: Adding a New Project**

```javascript
{
    id: 'new-app',
    title: 'My New App',
    category: 'Web Application',
    description: 'A modern web application built with React and Node.js for managing tasks and projects.',
    status: 'In Progress',
    progress: 75,
    color: 'bg-orange-500',
    icon: 'fas fa-rocket',
    url: 'file:///Users/henryoh/Documents/my-new-app/index.html',
    features: ['Task Management', 'User Authentication', 'Real-time Updates', 'Mobile Responsive'],
    techStack: ['React', 'Node.js', 'MongoDB', 'Express', 'Tailwind CSS'],
    files: '45+',
    lastUpdated: '2 hours ago',
    size: '5.1MB'
},
```

### 🔄 **After Adding a Project:**

1. **Save the file**
2. **Refresh your browser** (or reopen the HTML file)
3. **The new project will appear** in both the sidebar and main grid
4. **Test the links** to make sure they work

### 📱 **For Cloud Version:**

If you're using the cloud version (`master_hub_cloud.html`):
1. **Edit the same way** as the local version
2. **Re-upload to Google Drive** after making changes
3. **Update the shareable link** if needed

### 💡 **Pro Tips:**

1. **Keep IDs unique** - Use descriptive, lowercase IDs
2. **Update progress regularly** - Keep progress percentages current
3. **Use descriptive categories** - Help with organization
4. **Include all features** - List key functionality
5. **Update lastUpdated** - Keep timestamps current

### 🆘 **Troubleshooting:**

**If new project doesn't appear:**
- Check for syntax errors (missing commas, brackets)
- Make sure the project object is inside the `projects` array
- Refresh the browser page

**If styling looks wrong:**
- Verify color and icon names are correct
- Check that all required fields are included

**If links don't work:**
- Verify the URL path is correct
- Test the URL in a new browser tab

### 📖 **Quick Reference:**

```javascript
// Copy this template and fill in your details:
{
    id: 'your-id',
    title: 'Your Title',
    category: 'Your Category',
    description: 'Your Description',
    status: 'Complete', // or 'In Progress'
    progress: 100, // 0-100
    color: 'bg-blue-500',
    icon: 'fas fa-star',
    url: 'your-url',
    features: ['Feature 1', 'Feature 2'],
    techStack: ['Tech 1', 'Tech 2'],
    files: '10+',
    lastUpdated: 'Today',
    size: '1.0MB'
},
```
