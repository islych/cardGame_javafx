package com.myapp.models;

/**
 * Classe Card selon le diagramme UML
 * Relations: Card (0..*) ←→ (1) Theme
 */
public class Card {
    private int id;
    private String value; // e.g., "A", "cat.png" ou "red"
    private boolean matched;
    
    // Relation N:1 avec Theme (plusieurs cartes appartiennent à un thème)
    private Theme theme;

    // Constructeurs
    public Card() {
        this.matched = false;
    }

    public Card(int id, String value) {
        this.id = id;
        this.value = value;
        this.matched = false;
    }

    public Card(int id, String value, Theme theme) {
        this.id = id;
        this.value = value;
        this.matched = false;
        this.setTheme(theme);
    }

    // Getters et Setters selon le diagramme UML
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value;
    }

    public boolean isMatched() {
        return matched;
    }

    public void setMatched(boolean matched) {
        this.matched = matched;
    }

    // Méthodes pour gérer la relation avec Theme
    public Theme getTheme() {
        return theme;
    }

    public void setTheme(Theme theme) {
        // Supprimer l'ancienne relation si elle existe
        if (this.theme != null && this.theme.getCards().contains(this)) {
            this.theme.getCards().remove(this);
        }
        
        // Établir la nouvelle relation
        this.theme = theme;
        
        // Maintenir la cohérence bidirectionnelle
        if (theme != null && !theme.getCards().contains(this)) {
            theme.getCards().add(this);
        }
    }

    @Override
    public String toString() {
        return "Card{" +
                "id=" + id +
                ", value='" + value + '\'' +
                ", matched=" + matched +
                ", theme=" + (theme != null ? theme.getName() : "null") +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Card card = (Card) obj;
        return id == card.id;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(id);
    }
}
