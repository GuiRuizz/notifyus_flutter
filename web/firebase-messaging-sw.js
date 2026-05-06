// web/firebase-messaging-sw.js

importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyCXcdAmZZOSiumYPvjjX_QQnblJ0WelJqc",
  authDomain: "notifyus-45ace.firebaseapp.com",
  projectId: "notifyus-45ace",
  storageBucket: "notifyus-45ace.firebasestorage.app",
  messagingSenderId: "589099561251",
  appId: "1:589099561251:web:a7ccc0da6588835c699c96"
});

const messaging = firebase.messaging();