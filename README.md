# 🎓 Campus Eye - AI-Powered Campus Monitoring Dashboard

AI-powered campus safety and analytics platform with people counting, riding violations detection, and real-time alerts.

## ✨ Features

- 👥 **People Counting** - Real-time people counting with YOLO + SORT tracking
- 🏍️ **Riding Violations** - Helmet detection and violation tracking
- 🚨 **Real-time Alerts** - Dashboard notifications and popup alerts
- 📊 **Live Dashboard** - Modern web interface with real-time metrics
- 📸 **Violation Gallery** - View and manage violation screenshots
- 🔐 **Authentication** - Simple login system
- 🌐 **Multi-view** - Overview, detail, and multi-view modes

## 🚀 Quick Start

### Prerequisites
- Python 3.10 or higher
- pip

### Installation

1. **Clone the repository:**
```bash
git clone https://github.com/yourusername/campus-eye.git
cd campus-eye/koda
```

2. **Install dependencies:**
```bash
pip install -r requirements.txt
```

3. **Run the dashboard:**
```bash
python dashboard.py
```

4. **Access the dashboard:**
- Open: http://localhost:8000
- Default login: `dreamcrew@123` / `campus_ai`

## 📁 Project Structure

```
koda/
├── dashboard.py          # Main FastAPI server
├── dashboard.html        # Web interface
├── sort.py              # SORT tracking algorithm
├── requirements.txt     # Python dependencies
├── Dockerfile          # Docker configuration
└── README.md           # This file
```

## 🐳 Docker Deployment

```bash
# Build
docker build -t campus-eye .

# Run
docker run -p 8000:8000 campus-eye
```

## ☁️ Cloud Deployment

### Railway (Recommended)
1. Push code to GitHub
2. Go to [railway.app](https://railway.app)
3. Deploy from GitHub repo
4. Get your public URL!

### Render
1. Push code to GitHub
2. Go to [render.com](https://render.com)
3. Create Web Service from GitHub
4. Deploy!

See `DEPLOYMENT_GUIDE.md` for detailed instructions.

## 🔧 Configuration

- **Port**: Default 8000 (configurable via `PORT` env variable)
- **Models**: Uses YOLOv8n by default (`yolov8n.pt`)
- **Videos**: Sample videos included for testing

## 📚 Documentation

- `DEPLOYMENT_GUIDE.md` - Complete deployment guide
- `QUICK_DEPLOY.md` - Fast deployment steps
- `GITHUB_SETUP.md` - How to upload to GitHub
- `CLOUDFLARE_TUNNEL_SETUP.md` - Local tunnel setup
- `HACKATHON_PRODUCT_BRIEF.md` - Technical details

## 🛠️ Tech Stack

- **Backend**: FastAPI, Uvicorn
- **AI/ML**: Ultralytics YOLO, OpenCV
- **Frontend**: HTML, CSS, JavaScript, Chart.js
- **Tracking**: SORT algorithm
- **Deployment**: Docker, Railway, Render, Fly.io

## 📝 License

This project is part of a hackathon submission.

## 👥 Team

Campus Eye - AI Campus Monitoring System

## 🆘 Support

For issues or questions, please open an issue on GitHub.

---

**Made with ❤️ for campus safety**

