// Import and configure the Firebase SDK
importScripts('https://www.gstatic.com/firebasejs/9.0.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/9.0.0/firebase-messaging-compat.js');

const firebaseConfig = {
  apiKey: "AIzaSyBs42t5JX16vNfMItIbbJwOJdNYk67ebaM",
  authDomain: "projetomedhora.firebaseapp.com",
  databaseURL: "https://projetomedhora-default-rtdb.firebaseio.com",
  projectId: "projetomedhora",
  storageBucket: "projetomedhora.firebasestorage.app",
  messagingSenderId: "610896394023",
  appId: "1:610896394023:web:46b29789dc648f53b89b02"
};

// Retrieve firebase messaging
const messaging = firebase.messaging();

// Handle background messages
messaging.onBackgroundMessage((payload) => {
  console.log('Received background message ', payload);

  const notificationTitle = payload.notification.title;
  const notificationOptions = {
    body: payload.notification.body,
    icon: '/favicon.png'
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});
