<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🔥 BEASTMODE – Your Plan</title>
    <link href="https://fonts.googleapis.com/css2?family=Oswald:wght@400;500;600;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header>
    <h1>🔥 BEASTMODE</h1>
    <p>YOUR IRON PATH</p>
</header>

<main>
    <div class="user-bar">
        <span>👤 <strong>${sessionScope.user}</strong></span>
        <div style="display: flex; align-items: center;">
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">QUIT</a>
            <button id="modeToggle" class="mode-toggle" title="Switch light/dark">☀️</button>
        </div>
    </div>

    <section id="results">
        <h2>${name}'S BATTLE PLAN</h2>
        <p>GOAL: <strong>${goal}</strong></p>

        <div id="weeklyPlan">
            <h3>📅 7-DAY SPLIT</h3>
            <div class="week-grid">
                <c:forEach var="dayEntry" items="${weekPlan}">
                    <c:set var="day" value="${dayEntry.key}" />
                    <c:set var="workout" value="${dayEntry.value}" />

                    <div class="day-card">
                        <div class="day-header">
                            <span class="day-name">${day}</span>
                            <span class="day-focus">${workout.focus}</span>
                        </div>

                        <c:choose>
                            <c:when test="${empty workout.exercises}">
                                <div class="volume-container">
                                    <div class="volume-label">
                                        <span>🎯 REST DAY</span>
                                        <span class="volume-percent">RECOVERY</span>
                                    </div>
                                    <div class="volume-progress">
                                        <div class="progress-fill low" style="width:0%"></div>
                                    </div>
                                    <div class="volume-stats">😴 Active recovery – stretch & hydrate</div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="volume-container">
                                    <div class="volume-label">
                                        <span>⚡ VOLUME: ${workout.totalVolume} reps</span>
                                        <span class="volume-percent">
                                            <c:set var="maxVol" value="200" />
                                            <c:set var="percent" value="${workout.totalVolume * 100 / maxVol}" />
                                            <c:choose>
                                                <c:when test="${percent > 100}">100%+</c:when>
                                                <c:otherwise>${String.format("%.0f", percent)}%</c:otherwise>
                                            </c:choose>
                                        </span>
                                    </div>
                                    <div class="volume-progress">
                                        <div class="progress-fill ${workout.totalVolume > 150 ? 'high' : (workout.totalVolume > 100 ? 'moderate' : 'low')}" 
                                             style="width: ${percent > 100 ? 100 : percent}%;">
                                        </div>
                                    </div>
                                    <div class="volume-stats">🏋️ Intensity: ${workout.totalVolume > 150 ? 'MAX EFFORT' : (workout.totalVolume > 100 ? 'MODERATE' : 'LIGHT')}</div>
                                </div>

                                <div class="workout-container">
                                    <c:forEach var="ex" items="${workout.exercises}">
                                        <div class="exercise-item">
                                            <span class="ex-name">🔥 ${ex.name}</span>
                                            <span class="ex-details">${ex.sets} x ${ex.reps} | ${ex.muscleGroup}</span>
                                            <span class="ex-equip">🛠️ ${ex.equipment}</span>
                                            <span class="ex-reason">💡 ${ex.reason}</span>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </c:forEach>
            </div>
            <p class="regenerate-note">⚡ WANT A DIFFERENT SPLIT? REGENERATE THE PLAN!</p>
        </div>

        <p style="margin-top: 25px;"><a href="index.jsp" style="color: var(--accent-text); text-decoration: none; border-bottom: 2px solid var(--accent);">← BACK TO STATS</a></p>
    </section>
</main>

<footer>
    <p>&copy; 2026 BEASTMODE. NO PAIN, NO GAIN.</p>
</footer>

<!-- Chatbot Widget -->
<div class="chatbot-container">
    <button class="chatbot-toggle" id="chatbotToggle">💬</button>
    <div class="chatbot-window" id="chatbotWindow">
        <div class="chatbot-header">
            <span>🤖 IRON COACH</span>
            <button class="chatbot-close" id="chatbotClose">✖</button>
        </div>
        <div class="chatbot-messages" id="chatbotMessages">
        </div>
        <div class="chatbot-input">
            <input type="text" id="chatbotInput" placeholder="Type your question..." />
            <button id="chatbotSend">SEND</button>
        </div>
    </div>
</div>

<script>
(function() {
    const toggleBtn = document.getElementById('chatbotToggle');
    const windowEl = document.getElementById('chatbotWindow');
    const closeBtn = document.getElementById('chatbotClose');
    const messagesDiv = document.getElementById('chatbotMessages');
    const inputField = document.getElementById('chatbotInput');
    const sendBtn = document.getElementById('chatbotSend');

    function addInitialMessage() {
        addMessage("Yo! Ask me about your plan, form tips, or recovery.", 'bot');
    }

    toggleBtn.addEventListener('click', () => {
        windowEl.classList.toggle('active');
        if (windowEl.classList.contains('active')) inputField.focus();
    });

    closeBtn.addEventListener('click', () => windowEl.classList.remove('active'));

    function sendMessage() {
        const text = inputField.value.trim();
        if (!text) return;
        addMessage(text, 'user');
        inputField.value = '';
        fetch('${pageContext.request.contextPath}/chatbot', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'message=' + encodeURIComponent(text)
        })
        .then(r => r.text())
        .then(reply => addMessage(reply, 'bot'))
        .catch(e => addMessage('Error connecting to coach.', 'bot'));
    }

    function addMessage(txt, sender) {
        const wrapper = document.createElement('div');
        wrapper.className = 'message-wrapper ' + sender;
        const label = document.createElement('div');
        label.className = 'sender-label';
        label.textContent = sender === 'user' ? 'YOU' : 'COACH';
        const msgDiv = document.createElement('div');
        msgDiv.className = 'message';
        msgDiv.textContent = txt;
        wrapper.appendChild(label);
        wrapper.appendChild(msgDiv);
        messagesDiv.appendChild(wrapper);
        messagesDiv.scrollTop = messagesDiv.scrollHeight;
    }

    sendBtn.addEventListener('click', sendMessage);
    inputField.addEventListener('keypress', e => { if(e.key==='Enter') sendMessage(); });

    document.addEventListener('click', e => {
        if (!windowEl.contains(e.target) && e.target !== toggleBtn && !toggleBtn.contains(e.target))
            windowEl.classList.remove('active');
    });

    addInitialMessage();
})();
</script>

<!-- ===== DAY / NIGHT MODE TOGGLE ===== -->
<script>
(function() {
    const toggle = document.getElementById('modeToggle');
    const body = document.body;
    if (localStorage.getItem('theme') === 'light') {
        body.classList.add('light-mode');
        if (toggle) toggle.textContent = '🌙';
    }
    if (toggle) {
        toggle.addEventListener('click', () => {
            body.classList.toggle('light-mode');
            const isLight = body.classList.contains('light-mode');
            toggle.textContent = isLight ? '🌙' : '☀️';
            localStorage.setItem('theme', isLight ? 'light' : 'dark');
        });
    }
})();
</script>
</body>
</html>