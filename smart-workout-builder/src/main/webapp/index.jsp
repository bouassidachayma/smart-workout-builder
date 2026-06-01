<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>🔥 BEASTMODE Workout Builder</title>
    <link href="https://fonts.googleapis.com/css2?family=Oswald:wght@400;500;600;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<header>
    <h1>🔥 BEASTMODE</h1>
    <p>FORGE YOUR IRON PATH</p>
</header>

<main>
    <div class="user-bar">
        <span>👤 <strong>${sessionScope.user}</strong></span>
        <div style="display: flex; align-items: center;">
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">QUIT</a>
            <button id="modeToggle" class="mode-toggle" title="Switch light/dark">☀️</button>
        </div>
    </div>

    <section id="user-form">
        <h2>STATS</h2>
        <form action="plan" method="post">
            <label>NAME <input type="text" name="name" placeholder="Enter your name" required></label>
            <label>AGE <input type="number" name="age" required></label>
            <label>WEIGHT (kg) <input type="number" step="0.1" name="weight" required></label>

            <label>LEVEL
                <select name="fitnessLevel" required>
                    <option value="">Select</option>
                    <option value="beginner">BEGINNER</option>
                    <option value="intermediate">INTERMEDIATE</option>
                    <option value="advanced">ADVANCED</option>
                </select>
            </label>

            <label>GOAL
                <select name="goal" required>
                    <option value="">Select</option>
                    <option value="Build muscle">BUILD MUSCLE</option>
                    <option value="Lose fat">LOSE FAT</option>
                    <option value="Improve endurance">ENDURANCE</option>
                </select>
            </label>

            <!-- Equipment Toggle Switches -->
            <fieldset>
                <legend>🛠️ EQUIPMENT</legend>
                <div class="checkbox-list" id="equipmentList">
                    <div class="toggle-option" data-value="None">
                        <div class="toggle-switch"></div><span>🚫 NONE</span>
                    </div>
                    <div class="toggle-option" data-value="Bodyweight">
                        <div class="toggle-switch"></div><span>🧍 BODYWEIGHT</span>
                    </div>
                    <div class="toggle-option" data-value="Dumbbell">
                        <div class="toggle-switch"></div><span>🏋️ DUMBBELLS</span>
                    </div>
                    <div class="toggle-option" data-value="Barbell">
                        <div class="toggle-switch"></div><span>🏋️‍♂️ BARBELL</span>
                    </div>
                    <div class="toggle-option" data-value="Resistance bands">
                        <div class="toggle-switch"></div><span>🩹 BANDS</span>
                    </div>
                </div>
                <input type="hidden" name="equipment" id="equipmentHidden">
            </fieldset>

            <!-- Limitations Toggle Switches -->
            <fieldset>
                <legend>⚠️ INJURIES</legend>
                <div class="checkbox-list" id="limitationsList">
                    <div class="toggle-option" data-value="None">
                        <div class="toggle-switch"></div><span>✅ NONE</span>
                    </div>
                    <div class="toggle-option" data-value="Knee pain">
                        <div class="toggle-switch"></div><span>🦵 KNEE PAIN</span>
                    </div>
                    <div class="toggle-option" data-value="Shoulder issue">
                        <div class="toggle-switch"></div><span>💪 SHOULDER</span>
                    </div>
                    <div class="toggle-option" data-value="Lower back">
                        <div class="toggle-switch"></div><span>🔙 LOWER BACK</span>
                    </div>
                </div>
                <input type="hidden" name="limitations" id="limitationsHidden">
            </fieldset>

            <button type="submit">GENERATE PLAN</button>
        </form>
    </section>
</main>

<footer>
    <p>&copy; 2026 BEASTMODE. NO PAIN, NO GAIN.</p>
</footer>

<!-- Toggle Switch + Exclusive "None" Script -->
<script>
(function() {
    const selectedEquipment = new Set();
    const selectedLimitations = new Set();

    function setupToggle(containerId, selectedSet, hiddenFieldId) {
        const container = document.getElementById(containerId);
        if (!container) return;
        const options = container.querySelectorAll('.toggle-option');
        const hiddenField = document.getElementById(hiddenFieldId);

        function updateUI() {
            const isNone = selectedSet.has('None');
            options.forEach(opt => {
                const val = opt.dataset.value;
                const active = selectedSet.has(val);
                opt.classList.toggle('active', active);
                if (val !== 'None') {
                    opt.classList.toggle('disabled-option', isNone);
                }
            });
            hiddenField.value = Array.from(selectedSet).join(',');
        }

        options.forEach(opt => {
            opt.addEventListener('click', () => {
                const val = opt.dataset.value;
                if (val === 'None') {
                    if (selectedSet.has('None')) selectedSet.clear();
                    else { selectedSet.clear(); selectedSet.add('None'); }
                } else {
                    if (selectedSet.has('None')) selectedSet.delete('None');
                    if (selectedSet.has(val)) selectedSet.delete(val);
                    else selectedSet.add(val);
                }
                updateUI();
            });
        });
        updateUI();
    }

    setupToggle('equipmentList', selectedEquipment, 'equipmentHidden');
    setupToggle('limitationsList', selectedLimitations, 'limitationsHidden');
})();
</script>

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
        addMessage("Yo! Ask me about lifts, recovery, or your plan.", 'bot');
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
    // saved preference – default is dark (no class)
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