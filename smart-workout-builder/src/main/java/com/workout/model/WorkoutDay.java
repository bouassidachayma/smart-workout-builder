package com.workout.model;

import java.util.List;

public class WorkoutDay {
    private String focus;          // e.g., "Push Day"
    private List<Exercise> exercises;
    private int totalVolume;       // sets * reps

    public WorkoutDay(String focus, List<Exercise> exercises) {
        this.focus = focus;
        this.exercises = exercises;
        this.totalVolume = exercises.stream().mapToInt(e -> e.getSets() * e.getReps()).sum();
    }

    public String getFocus() { return focus; }
    public List<Exercise> getExercises() { return exercises; }
    public int getTotalVolume() { return totalVolume; }
}