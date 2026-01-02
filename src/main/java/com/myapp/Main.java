package com.myapp;

import com.myapp.utils.SceneManager;
import javafx.application.Application;
import javafx.stage.Stage;

/**
 * Classe principale de l'application Memory Game avec authentification
 */
public class Main extends Application {
    @Override
    public void start(Stage stage) throws Exception {
        SceneManager.initialize(stage);
        
        // Vérifier s'il y a un utilisateur déjà connecté (session persistante)
         String currentUserId = System.getProperty("currentUserId");
        if (currentUserId != null && !currentUserId.equals("-1")) {
            // Utilisateur déjà connecté, aller directement à l'accueil
            SceneManager.show("home");
        } else {
            // Pas d'utilisateur connecté, afficher l'écran de connexion
            SceneManager.show("login");
        }
    }

    public static void main(String[] args) {
        launch(args);
    }
}
