package moviefan;

public class FavoritesManager {
    String favoriteMovie = "Batman TDK";
    String favoriteActor = "Al Pacino";

    public boolean checkFavoriteMovie(String movieName) {
        if (favoriteMovie.equals(movieName)) {
            return true;
        } else {
            return false;
        }
    }
    public boolean checkFavoriteActor(String actorName) {
        if (favoriteActor.equals(actorName)) {
            return true;
        } else {
            return false;
        }
    }

}

