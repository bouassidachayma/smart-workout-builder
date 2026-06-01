package com.workout.servlet;

import com.workout.model.WorkoutDay;
import com.workout.util.WorkoutGenerator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/plan")
public class WorkoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String goal = req.getParameter("goal");
        String fitnessLevel = req.getParameter("fitnessLevel");

        String[] equipmentArr = req.getParameterValues("equipment");
        Set<String> equipment = new HashSet<>();
        if (equipmentArr != null) Collections.addAll(equipment, equipmentArr);

        String[] limitArr = req.getParameterValues("limitations");
        Set<String> limitations = new HashSet<>();
        if (limitArr != null) Collections.addAll(limitations, limitArr);

        Map<String, WorkoutDay> weekPlan = WorkoutGenerator.generateWeeklyPlan(goal, fitnessLevel, equipment, limitations);

        req.setAttribute("name", name);
        req.setAttribute("goal", goal);
        req.setAttribute("weekPlan", weekPlan);
        req.getRequestDispatcher("/WEB-INF/views/result.jsp").forward(req, resp);
    }
}