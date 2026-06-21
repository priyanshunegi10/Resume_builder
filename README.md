# 📄 AI Resume Builder

A smart, intuitive resume builder that automatically generates professional skills and profile summaries based on user inputs using the power of Google's Gemini AI.

## 🚀 Features

*   **Dynamic Form Inputs:** Easily fill in personal details, education, and work experience.
*   **AI-Powered Content Generation:** Integrates with the Gemini API to auto-generate highly relevant skills and professional summaries tailored to the provided profile.
*   **Real-time Preview:** See your resume take shape as you enter your data.
*   **Export to PDF:** [Add this if your app supports downloading the resume].
*   **Clean UI/UX:** Minimalist design focused on user experience.

## 🛠️ Tech Stack

*   **Frontend:** [e.g., Flutter / React / HTML, CSS, JS]
*   **State Management:** [e.g., GetX, Provider, Redux]
*   **AI Integration:** Google Gemini API
*   **Other Packages/Tools:** [e.g., HTTP, PDF package, etc.]

## 📸 App Preview & Screenshots

<p align="center">
  <video src="https://github.com/user-attachments/assets/3d776ace-ba6a-4e9a-8507-7e9240bdb354" width="250" autoplay loop muted playsinline></video>
</p>


## ⚙️ Installation & Setup

Follow these steps to run the project locally.


1.  **Clone the repository:**
```bash
    git clone [https://github.com/priyanshunegi10/Resume_builder])
```


2.  **Navigate to the project directory:**
```bash
    cd resume-builder
```


3.  **Install dependencies:**
```bash
    [e.g., flutter pub get OR npm install]
```


4.  **Setup Gemini API Key:**
    *   Get an API key from Google AI Studio.
    *   Create a `.env` file in the root directory.
    *   Add your key: `GEMINI_API_KEY=your_api_key_here`
    *   *(Note: Ensure `.env` is added to your `.gitignore` file)*


5.  **Run the app:**
```bash
    [e.g., flutter run]
```


## 🧠 How the AI Integration Works

The app takes basic user inputs (like job title and years of experience) and constructs a structured prompt. This prompt is sent to the Gemini API, which processes the context and returns professional, industry-standard bullet points for the summary and skills sections. This eliminates the writer's block most users face when building a resume.
