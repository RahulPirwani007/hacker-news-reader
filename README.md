# 📰 Hacker News Reader App

A simple Flutter application that fetches and displays top stories from the Hacker News API.

## ✨ Features

- Fetch Top 30 Hacker News stories
- Clean UI inspired by Hacker News
- Login / Create Account screen
- Navigation between Home & Login page
- Loading indicator while fetching data
- Responsive Flutter UI

---

## 📸 Screenshots

### Home Screen

![Home Screen](screenshots/home.png)

### Login Screen

![Login Screen](screenshots/login.png)

### Create Account Screen

![Login Screen](screenshots/create_account.png)

---

## 🔗 API Used

Hacker News Official Firebase API

```txt
https://hacker-news.firebaseio.com/v0/topstories.json
```

---

## 📁 Project Structure

```txt
lib/
│
├── main.dart
├── pages/
│   ├── hacker_news_screen.dart
│   └── login_page.dart
│
├── widget/
│   └── hacker_news_button.dart
```

---

## 🛠 Packages Used

### http

```yaml
dependencies:
  http: ^1.6.0
```

---
