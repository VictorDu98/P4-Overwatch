FROM python:3.12

WORKDIR /app

RUN apt-get update && apt-get install -y \
    libgl1 \
    libegl1 \
    libglib2.0-0 \
    libxkbcommon0 \
    libxkbcommon-x11-0 \
    libxcb-cursor0 \
    libxcb-icccm4 \
    libxcb-image0 \
    libxcb-keysyms1 \
    libxcb-randr0 \
    libxcb-render-util0 \
    libxcb-shape0 \
    libxcb-xfixes0 \
    libxcb-xinerama0 \
    libxcb-xkb1 \
    libx11-6 \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv venv

ENV PATH="/app/venv/bin:$PATH"
ENV DISPLAY=:0

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 6080

CMD ["bash", "-c", "Xvfb :0 -screen 0 1280x800x24 & sleep 2 && x11vnc -display :0 -forever -nopw -shared & websockify --web=/usr/share/novnc/ 6080 localhost:5900 & python app.py"]