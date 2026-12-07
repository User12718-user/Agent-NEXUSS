FROM python:3.12-slim
WORKDIR /srv/nexuss
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app ./app
RUN mkdir -p /srv/nexuss/data /srv/nexuss/workspace
ENV NEXUSS_DATABASE=/srv/nexuss/data/nexuss.db
ENV NEXUSS_WORKSPACE=/srv/nexuss/workspace
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
