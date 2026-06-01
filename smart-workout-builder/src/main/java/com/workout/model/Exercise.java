package com.workout.model;

public class Exercise {
    private String name;
    private String muscleGroup;
    private int sets;
    private int reps;
    private String equipment;
    private String reason;

    public Exercise(String name, String muscleGroup, int sets, int reps, String equipment, String reason) {
        this.name = name;
        this.muscleGroup = muscleGroup;
        this.sets = sets;
        this.reps = reps;
        this.equipment = equipment;
        this.reason = reason;
    }

    public String getName() { return name; }
    public String getMuscleGroup() { return muscleGroup; }
    public int getSets() { return sets; }
    public int getReps() { return reps; }
    public String getEquipment() { return equipment; }
    public String getReason() { return reason; }
}