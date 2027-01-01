FROM python:3.13-slim

WORKDIR /minecraft-discord-bot

COPY ./discordbot ./discordbot
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

ENV PYTHONPATH=/minecraft-discord-bot
CMD [ "python", "-u", "./discordbot/main.py" ]
