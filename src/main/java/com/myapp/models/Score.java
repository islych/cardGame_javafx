package com.myapp.models;

import java.time.LocalDateTime;

/**
 * Classe Score selon le diagramme UML
 * Relations: Score (0..*) ←→ (1) User et Score (0..*) ←→ (1) Theme
 */
public class Score {
    private int id;
    private User user;           // Relation N:1 avec User
    private Theme theme;         // Relation N:1 avec Theme
    private int attempts;
    private int timeSeconds;
    private LocalDateTime playedAt;

    // Constructeurs
    public Score() {
        this.playedAt = LocalDateTime.now();
    }

    public Score(User user, Theme theme, int attempts, int timeSeconds) {
        this.setUser(user);
        this.setTheme(theme);
        this.attempts = attempts;
        this.timeSeconds = timeSeconds;
        this.playedAt = LocalDateTime.now();
    }

    public Score(int id, User user, Theme theme, int attempts, int timeSeconds, LocalDateTime playedAt) {
        this.id = id;
        this.setUser(user);
        this.setTheme(theme);
        this.attempts = attempts;
        this.timeSeconds = timeSeconds;
        this.playedAt = playedAt;
    }

    // Getters et Setters selon le diagramme UML
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public User getUser() { 
        return user; 
    }
    
    public void setUser(User user) { 
        // Supprimer l'ancienne relation si elle existe
        if (this.user != null && this.user.getScores().contains(this)) {
            this.user.getScores().remove(this);
        }
        
        // Établir la nouvelle relation
        this.user = user; 
        
        // Maintenir la cohérence bidirectionnelle
        if (user != null && !user.getScores().contains(this)) {
            user.getScores().add(this);
        }
    }

    public Theme getTheme() { 
        return theme; 
    }
    
    public void setTheme(Theme theme) { 
        // Supprimer l'ancienne relation si elle existe
        if (this.theme != null && this.theme.getScores().contains(this)) {
            this.theme.getScores().remove(this);
        }
        
        // Établir la nouvelle relation
        this.theme = theme; 
        
        // Maintenir la cohérence bidirectionnelle
        if (theme != null && !theme.getScores().contains(this)) {
            theme.getScores().add(this);
        }
    }

    public int getAttempts() {
        return attempts;
    }

    public void setAttempts(int attempts) {
        this.attempts = attempts;
    }

    public int getTimeSeconds() {
        return timeSeconds;
    }

    public void setTimeSeconds(int timeSeconds) {
        this.timeSeconds = timeSeconds;
    }

    public LocalDateTime getPlayedAt() {
        return playedAt;
    }

    public void setPlayedAt(LocalDateTime playedAt) {
        this.playedAt = playedAt;
    }

    @Override
    public String toString() {
        return "Score{" +
                "id=" + id +
                ", user=" + (user != null ? user.getFullName() : "null") +
                ", theme=" + (theme != null ? theme.getName() : "null") +
                ", attempts=" + attempts +
                ", timeSeconds=" + timeSeconds +
                ", playedAt=" + playedAt +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Score score = (Score) obj;
        return id == score.id;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(id);
    }
}
