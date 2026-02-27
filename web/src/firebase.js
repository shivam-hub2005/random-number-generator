// 🔥 Firebase SDK imports (MODULAR v9)
import { initializeApp } from "https://www.gstatic.com/firebasejs/9.23.0/firebase-app.js";
import { getAnalytics } from "https://www.gstatic.com/firebasejs/9.23.0/firebase-analytics.js";
import { 
    getAuth, 
    GoogleAuthProvider, 
    signInWithRedirect, 
    getRedirectResult 
} from "https://www.gstatic.com/firebasejs/9.23.0/firebase-auth.js";
import { 
    getFirestore, 
    doc, 
    setDoc, 
    collection, 
    query, 
    orderBy, 
    limit, 
    onSnapshot 
} from "https://www.gstatic.com/firebasejs/9.23.0/firebase-firestore.js";


// ✅ Tumhara Firebase Config (AS-IT-IS)
const firebaseConfig = {
  apiKey: "AIzaSyC8Pa8BR7hGfPdi0Jd6dk2_tj-W2agkZoY",
  authDomain: "random-number-generator-7ec71.firebaseapp.com",
  projectId: "random-number-generator-7ec71",
  storageBucket: "random-number-generator-7ec71.firebasestorage.app",
  messagingSenderId: "1098477154354",
  appId: "1:1098477154354:web:644c23ce9970bcdf3e0c2b",
  measurementId: "G-ZR4RJ6HJV6"
};

// 🔥 Initialize Firebase
const app = initializeApp(firebaseConfig);
getAnalytics(app);

// 🔐 Auth & DB
export const auth = getAuth(app);
export const db = getFirestore(app);

// 👤 Google Login
const provider = new GoogleAuthProvider();

window.googleLogin = function () {
    signInWithRedirect(auth, provider);
};

// 🔄 Redirect result (after Google login)
getRedirectResult(auth)
    .then((result) => {
        if (result && result.user) {
            window.user = result.user;
            loadLeaderboard();
        }
    })
    .catch((error) => {
        console.error("Login Error:", error);
    });

// 💾 Save user score to Firestore
window.saveScore = async function (luckyCount) {
    if (!window.user) return;

    await setDoc(doc(db, "leaderboard", user.uid), {
        name: user.displayName,
        lucky: luckyCount
    });
};

// 🏆 Load leaderboard (Top 5)
window.loadLeaderboard = function () {
    const q = query(
        collection(db, "leaderboard"),
        orderBy("lucky", "desc"),
        limit(5)
    );

    onSnapshot(q, (snapshot) => {
        const list = document.getElementById("leaderboard");
        if (!list) return;

        list.innerHTML = snapshot.docs
            .map(doc => `<li>${doc.data().name} - ${doc.data().lucky}</li>`)
            .join("");
    });
};
