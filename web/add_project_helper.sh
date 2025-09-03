#!/bin/bash

echo "=== Master Project Hub - Add New Project Helper ==="
echo

echo "📝 To add a new project to your Master Project Hub:"
echo
echo "1. 📍 Open master_hub.html in a text editor"
echo "2. 🔍 Find line 273: projects: ["
echo "3. 📝 Add your new project before line 370: ],"
echo "4. 💾 Save the file"
echo "5. 🔄 Refresh your browser"
echo
echo "📋 Project template to copy:"
echo
cat << 'TEMPLATE'
{
    id: 'your-project-id',
    title: 'Your Project Name',
    category: 'Project Category',
    description: 'What your project does.',
    status: 'Complete', // or 'In Progress'
    progress: 100, // 0-100
    color: 'bg-blue-500', // bg-green-500, bg-purple-500, etc.
    icon: 'fas fa-star', // fas fa-rocket, fas fa-code, etc.
    url: 'file:///path/to/your/project.html',
    features: ['Feature 1', 'Feature 2', 'Feature 3'],
    techStack: ['Tech 1', 'Tech 2', 'Tech 3'],
    files: '10+',
    lastUpdated: 'Today',
    size: '1.0MB'
},
TEMPLATE
echo
echo "🎨 Available colors: bg-blue-500, bg-green-500, bg-purple-500, bg-yellow-500, bg-red-500, bg-indigo-500, bg-teal-500, bg-orange-500"
echo
echo "🔧 Available icons: fas fa-star, fas fa-rocket, fas fa-code, fas fa-database, fas fa-mobile-alt, fas fa-globe, fas fa-shield-alt"
echo
echo "📖 For detailed instructions, see: add_new_projects_guide.md"
