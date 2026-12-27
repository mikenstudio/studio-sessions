class StringMethods {

    static String artist(String track) {
        int separator = track.indexOf(" - ");
        return track.substring(0, separator);
    }
}
