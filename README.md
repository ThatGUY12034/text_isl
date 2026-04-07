# Text to Indian Sign Language (ISL)

A summer project that translates English text into Indian Sign Language animations.

## 🚀 Quick Start (Recommended for Neel)

To get everything running without manual setup, use Docker and Git LFS:

1. **Install [Git LFS](https://git-lfs.com/)** (Crucial if this is your first time cloning).
2. **Clone the project**:
   ```bash
   git clone <your-repo-url>
   cd text_to_isl
   git lfs pull  # Ensures the 350MB language model is downloaded
   ```
3. **Start with Docker**:
   ```bash
   docker compose build
   docker compose up
   ```
4. **Access the UI**: Go to [http://localhost:8080](http://localhost:8080)

---

## 🛠 Features & Tech Stack
- **Languages**: Python, Javascript
- **Back-end**: Flask
- **NLP Tools**: [Stanza](https://stanfordnlp.github.io/stanza/), [NLTK](https://www.nltk.org/), [Stanford Parser](https://nlp.stanford.edu/software/lex-parser.shtml)
- **Animation**: [SIGML](https://vh.cmp.uea.ac.uk/index.php/SiGML) / [CWA Signing Avatars](https://vh.cmp.uea.ac.uk/index.php/CWA_Signing_Avatars)

## 📦 Local Installation (Manual)
If you prefer not to use Docker:
1. Ensure **Java** is installed and `JAVA_HOME` is set.
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   pip install spacy
   ```
3. Run the application:
   ```bash
   python main.py
   ```
4. Access at `http://127.0.0.1:5000/`.

## 📝 Important Notes
- **SIGML Accuracy**: The animations depend on pre-made SIGML files which may not be 100% linguistically accurate for all ISL variations.
- **Stanford Parser**: The parser model is managed via Git LFS. If you run into errors about missing files, double-check that you ran `git lfs pull`.

---
*Credits for word reordering logic: [sahilkhoslaa/AudioToSignLanguageConverter](https://github.com/sahilkhoslaa/AudioToSignLanguageConverter)*
