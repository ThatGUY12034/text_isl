FROM python:3.12

COPY --from=eclipse-temurin:8-jre /opt/java/openjdk /opt/java/openjdk
ENV JAVA_HOME=/opt/java/openjdk
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# Set working directory
WORKDIR /root

# Copy and install dependencies FIRST (cached unless requirements.txt changes)
COPY requirements.txt .
RUN pip install --upgrade pip setuptools wheel
RUN pip install spacy
RUN pip install -r requirements.txt

# Copy stanza resources
COPY stanza_resources /root/stanza_resources

# Copy everything else LAST (changes frequently)
COPY . .

# Expose port 5000
EXPOSE 5000

CMD ["python", "main.py"]