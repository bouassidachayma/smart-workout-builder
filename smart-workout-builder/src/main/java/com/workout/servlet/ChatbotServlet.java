package com.workout.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/chatbot")
public class ChatbotServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/plain; charset=UTF-8");
        resp.getWriter().print("🤖 Iron Coach is online. Send POST with message.");
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String msg = req.getParameter("message");
        String reply = getReply(msg);
        resp.setContentType("text/plain; charset=UTF-8");
        resp.getWriter().print(reply);
    }

    private String getReply(String msg) {
        if (msg == null || msg.trim().isEmpty()) return "I didn't catch that.";
        String lower = msg.toLowerCase();
        if (lower.contains("muscle") || lower.contains("gain")) return "Focus on compound lifts (squat, bench, deadlift) and eat in a slight surplus.";
        if (lower.contains("fat") || lower.contains("weight loss")) return "Combine strength training with moderate cardio and a calorie deficit.";
        if (lower.contains("sore") || lower.contains("recovery")) return "Muscle soreness is normal. Ensure you sleep well and stay hydrated.";
        if (lower.contains("form") || lower.contains("technique")) return "Always prioritize proper form over heavy weight to prevent injury.";
        if (lower.contains("hello") || lower.contains("hi")) return "Hey! Ready to crush your workout? Ask me anything about training.";
        if (lower.contains("thank")) return "You're welcome! Keep pushing! 💪";
        return "I can answer about muscle gain, fat loss, recovery, and form. What do you want to know?";
    }
}
