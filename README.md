# ✨ Smart Photo Fix Studio

**An AI-powered web app with 11 photo editing tools in one simple workspace.**

![Python](https://img.shields.io/badge/Python-3.10-blue)
![Flask](https://img.shields.io/badge/Flask-Web%20App-black)
![Docker](https://img.shields.io/badge/Docker-Containerized-2496ED)

## 🔗 Live Demo

**[Open Smart Photo Fix Studio](https://smart-photo-fix-studio-1.onrender.com)**

> Hosted on Render's free tier. The first request after inactivity can take about a minute.

## 🚀 Features

| Tool | What it does |
|---|---|
| ✂️ Remove Background | Removes the background using AI |
| ✨ Auto Enhance | Adjusts brightness, contrast and sharpness |
| 🔇 Noise Reduction | Reduces grain and noise |
| ↔️ Resize Image | Changes width and height |
| 🪪 ID Photo Mode | White background at 600 × 600 px |
| 📦 Batch Processing | Removes backgrounds from multiple images and returns a ZIP |
| 🎨 Filters | Black and white, sepia, vintage, cool and warm |
| 🗜️ Compress Image | Reduces file size towards a target in KB |
| 🖌️ Background Color | White, black or grey background |
| 🌫️ Blur Background | Keeps the subject sharp and blurs the rest |
| ☀️ Reduce Glare | Best-effort reduction of bright spots |

The interface also includes **dark mode**, **drag and drop upload** and a **before and after preview**.

## 🛠️ Tech Stack

- **Backend:** Python, Flask
- **Image processing:** OpenCV, Pillow, NumPy
- **AI:** U²-Net (`u2netp` model from the rembg project), ONNX Runtime
- **Frontend:** HTML, CSS, JavaScript
- **Deployment:** Docker, Render

## ⚙️ How It Works

```text
Upload image → Select tool → Flask backend → Image processing → Preview → Download
```

## 📁 Project Structure

```text
Smart-Photo-Fix-Studio/
├── app.py
├── requirements.txt
├── Dockerfile
├── .gitignore
└── README.md
```

## 💻 Run Locally

```bash
git clone https://github.com/tejaswinisoni13/Smart-Photo-Fix-Studio.git
cd Smart-Photo-Fix-Studio
python -m venv .venv
.venv\Scripts\activate          # Windows
# source .venv/bin/activate     # macOS / Linux
pip install -r requirements.txt
# download the model: https://github.com/danielgatis/rembg/releases/download/v0.0.0/u2netp.onnx
# and save it in this folder as u2netp.onnx
python app.py
```

Open `http://localhost:7860`.

## ☁️ Deploy on Render

1. Create a **New Web Service** and connect this repository.
2. Choose **Docker** as the language and `main` as the branch.
3. Select an instance type.
4. Add the environment variable `OMP_NUM_THREADS` = `1`.
5. Click **Deploy Web Service**.

## 🔒 Privacy

Uploaded images are processed in memory. The app has no database or user accounts and does not permanently store images.

## ⚠️ Limitations

- Free hosting is slow and has limited memory, so large images or batches may fail.
- Photos are scaled to a maximum of 1600 px for background tools.
- Fine edges such as hair may not be cut out perfectly.

## 🔮 Future Improvements

- Better error messages for invalid files
- More accurate background removal
- Improved batch processing and mobile layout
- User accounts and processing history

## 👩‍💻 Team

| Name | Role |
|---|---|
| **Tejaswini Soni** | AI / Python: background removal, enhancement, filters, compression, denoising |
| **Nidhi Panchaya** | Web Development: frontend UI/UX, integration |

## 📄 License

This project was developed as an academic project.
