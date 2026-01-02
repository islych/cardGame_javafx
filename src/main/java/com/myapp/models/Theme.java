package com.myapp.models;

import java.util.ArrayList;
import java.util.List;

/**
 * Classe Theme selon le diagramme UML
 * Relations: Theme (1) ←→ (0..*) Score et Theme (1) ←→ (0..*) Card
 */
public class Theme {
    private int id;
    private String name;
    
    // Relation 1:N avec Score (un thème peut être utilisé dans plusieurs scores)
    private List<Score> scores;
    
    // Relation 1:N avec Card (un thème peut avoir plusieurs cartes)
    private List<Card> cards;

    // Constructeurs
    public Theme() {
        this.scores = new ArrayList<>();
        this.cards = new ArrayList<>();
    }

    public Theme(int id, String name) {
        this.id = id;
        this.name = name;
        this.scores = new ArrayList<>();
        this.cards = new ArrayList<>();
    }

    public Theme(String name) {
        this.name = name;
        this.scores = new ArrayList<>();
        this.cards = new ArrayList<>();
    }

    // Getters et Setters selon le diagramme UML
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    // Méthodes pour gérer la relation avec Score
    public List<Score> getScores() {
        return scores;
    }

    public void setScores(List<Score> scores) {
        this.scores = scores != null ? scores : new ArrayList<>();
    }

    public void addScore(Score score) {
        if (score != null && !this.scores.contains(score)) {
            this.scores.add(score);
            score.setTheme(this);
        }
    }

    public void removeScore(Score score) {
        if (score != null && this.scores.contains(score)) {
            this.scores.remove(score);
            score.setTheme(null);
        }
    }

    // Méthodes pour gérer la relation avec Card
    public List<Card> getCards() {
        return cards;
    }

    public void setCards(List<Card> cards) {
        this.cards = cards != null ? cards : new ArrayList<>();
        // Maintenir la cohérence bidirectionnelle
        for (Card card : this.cards) {
            card.setTheme(this);
        }
    }

    public void addCard(Card card) {
        if (card != null && !this.cards.contains(card)) {
            this.cards.add(card);
            card.setTheme(this);
        }
    }

    public void removeCard(Card card) {
        if (card != null && this.cards.contains(card)) {
            this.cards.remove(card);
            card.setTheme(null);
        }
    }

    @Override
    public String toString() {
        return name;
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Theme theme = (Theme) obj;
        return id == theme.id;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(id);
    }
}
