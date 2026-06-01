package com.workout.util;

import com.workout.model.Exercise;
import com.workout.model.WorkoutDay;

import java.util.*;

public class WorkoutGenerator {

    private static final Map<String, List<Exercise>> EXERCISE_DB = new LinkedHashMap<>();

    static {
        List<Exercise> pushExercises = Arrays.asList(
            new Exercise("Bench Press", "Chest", 4, 8, "Barbell/Dumbbell", "Compound lift for upper body strength."),
            new Exercise("Overhead Press", "Shoulders", 3, 10, "Dumbbell", "Builds shoulder mass and stability."),
            new Exercise("Tricep Dips", "Triceps", 3, 12, "Bodyweight/Parallel Bars", "Isolates triceps for arm definition."),
            new Exercise("Incline Dumbbell Press", "Upper Chest", 3, 10, "Dumbbell", "Targets upper pectorals."),
            new Exercise("Lateral Raises", "Shoulders", 3, 15, "Dumbbell", "Widens shoulder appearance.")
        );

        List<Exercise> pullExercises = Arrays.asList(
            new Exercise("Pull-ups", "Back", 4, 8, "Bodyweight/Bar", "Builds back width and grip strength."),
            new Exercise("Barbell Rows", "Back", 4, 10, "Barbell", "Thickens mid-back."),
            new Exercise("Bicep Curls", "Biceps", 3, 12, "Dumbbell", "Isolates biceps for arm growth."),
            new Exercise("Face Pulls", "Rear Delts", 3, 15, "Cable/Band", "Improves posture and shoulder health."),
            new Exercise("Hammer Curls", "Biceps/Brachialis", 3, 12, "Dumbbell", "Adds thickness to arms.")
        );

        List<Exercise> legExercises = Arrays.asList(
            new Exercise("Squats", "Quadriceps/Glutes", 4, 8, "Barbell", "King of lower body exercises."),
            new Exercise("Romanian Deadlifts", "Hamstrings", 3, 10, "Barbell/Dumbbell", "Strengthens posterior chain."),
            new Exercise("Leg Press", "Quadriceps", 3, 12, "Machine", "Adds leg mass with less spinal loading."),
            new Exercise("Calf Raises", "Calves", 4, 15, "Machine/Bodyweight", "Builds calf muscles."),
            new Exercise("Lunges", "Glutes/Quads", 3, 12, "Dumbbell", "Unilateral leg strength and balance.")
        );

        List<Exercise> fullBodyExercises = Arrays.asList(
            new Exercise("Burpees", "Full Body", 3, 15, "Bodyweight", "Cardio and muscular endurance."),
            new Exercise("Kettlebell Swings", "Posterior Chain", 4, 20, "Kettlebell", "Explosive power and fat loss."),
            new Exercise("Push-ups", "Chest/Triceps", 3, 20, "Bodyweight", "Classic upper body endurance."),
            new Exercise("Plank", "Core", 3, 60, "Bodyweight", "Core stability and strength."),
            new Exercise("Mountain Climbers", "Core/Cardio", 3, 20, "Bodyweight", "Core engagement with cardio.")
        );

        EXERCISE_DB.put("Push", pushExercises);
        EXERCISE_DB.put("Pull", pullExercises);
        EXERCISE_DB.put("Legs", legExercises);
        EXERCISE_DB.put("Full Body", fullBodyExercises);
    }

    public static Map<String, WorkoutDay> generateWeeklyPlan(String goal, String fitnessLevel,
                                                             Set<String> equipment, Set<String> limitations) {
        Map<String, WorkoutDay> weekPlan = new LinkedHashMap<>();
        String[] days = {"Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"};
        Random rand = new Random();

        List<String> workoutTypes = new ArrayList<>();
        if ("Build muscle".equalsIgnoreCase(goal) || "Lose fat".equalsIgnoreCase(goal)) {
            if ("beginner".equalsIgnoreCase(fitnessLevel)) {
                workoutTypes = Arrays.asList("Full Body", "Rest", "Full Body", "Rest", "Full Body", "Rest", "Rest");
            } else {
                workoutTypes = Arrays.asList("Push", "Pull", "Legs", "Push", "Pull", "Legs", "Rest");
            }
        } else { // endurance
            workoutTypes = Arrays.asList("Full Body", "Full Body", "Rest", "Full Body", "Full Body", "Rest", "Rest");
        }

        for (int i = 0; i < days.length; i++) {
            String type = workoutTypes.get(i);
            if ("Rest".equals(type)) {
                weekPlan.put(days[i], new WorkoutDay("Rest Day", new ArrayList<>()));
                continue;
            }

            List<Exercise> available = new ArrayList<>(EXERCISE_DB.get(type));
            // Filter by equipment
            if (!equipment.contains("Barbell") && !equipment.contains("Dumbbell")) {
                available.removeIf(e -> e.getEquipment().contains("Barbell") || e.getEquipment().contains("Dumbbell"));
            }
            // Filter by limitations
            if (limitations.contains("Knee pain")) {
                available.removeIf(e -> e.getName().toLowerCase().contains("squat") || e.getName().toLowerCase().contains("lunge"));
            }
            if (limitations.contains("Shoulder issue")) {
                available.removeIf(e -> e.getName().toLowerCase().contains("press") || e.getName().toLowerCase().contains("pull-up"));
            }
            if (limitations.contains("Lower back")) {
                available.removeIf(e -> e.getName().toLowerCase().contains("deadlift") || e.getName().toLowerCase().contains("row"));
            }

            Collections.shuffle(available);
            List<Exercise> selected = available.subList(0, Math.min(5, available.size()));
            weekPlan.put(days[i], new WorkoutDay(type + " Day", new ArrayList<>(selected)));
        }
        return weekPlan;
    }
}