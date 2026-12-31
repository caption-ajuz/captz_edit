package com.imaginstudio.imagetools.pixellab.malayalam;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Offline Malayalam legacy font encoding converter ported strictly from
 * Kalkandam's verified reference implementation ({@code ref/malayalam.js}).
 *
 * <p>Confirmed encodings in reference:
 * <ul>
 *   <li>{@link #ENCODING_FML} ("fml") — uses {@code '\u00EF'} ({@code ï}) for {@code ണ്ട}.</li>
 *   <li>{@link #ENCODING_ML} ("ml") — uses {@code '\u00AD'} (soft hyphen) for {@code ണ്ട}.</li>
 *   <li>{@link #ENCODING_KV} ("kv") — listed in {@code ENCODINGS}; shares the exact same mapping
 *       as {@link #ENCODING_ML} in the reference (no distinct KV-only table exists).</li>
 * </ul>
 * Reverse conversion ({@link #fromLegacy(String)}) converts FML / ML / KV legacy text back to
 * Unicode (NFC). Manglish/phonetic transliteration functions are intentionally excluded.
 */
public final class MalayalamFontConverter {

    public static final String ENCODING_ML = "ml";
    public static final String ENCODING_FML = "fml";
    public static final String ENCODING_KV = "kv";

    private static final char VIRAMA = '\u0D4D'; // ്
    private static final char ZWJ = '\u200D';
    private static final char ZWNJ = '\u200C';
    private static final char RA = '\u0D30';     // ര
    private static final char RAKAR = '{';
    private static final int MAX_CONJUNCT = 3;

    private static final char NDA_FML = '\u00EF'; // ï
    private static final char NDA_ML = '\u00AD';  // soft hyphen

    private static final Map<Character, String> CONSONANTS = new HashMap<Character, String>();
    private static final Map<Character, String> VOWELS = new HashMap<Character, String>();
    private static final Map<Character, String[]> SIGNS = new HashMap<Character, String[]>();
    private static final Map<Character, String> MODIFIERS = new HashMap<Character, String>();
    private static final Map<Character, String> CHILLUS = new HashMap<Character, String>();
    private static final Map<String, String> CONJUNCTS = new HashMap<String, String>();
    private static final Map<Character, String> POST_BASE = new HashMap<Character, String>();

    private static final Map<Character, String> GLYPH_TO_UNICODE = new HashMap<Character, String>();
    private static final Map<Character, String> VOWEL_GLYPHS = new HashMap<Character, String>();
    private static final Map<String, String> VOWEL_LENGTHENED = new HashMap<String, String>();
    private static final Map<Character, String> POST_GLYPHS = new HashMap<Character, String>();
    private static final Map<Character, String> POST_BASE_GLYPHS = new HashMap<Character, String>();
    private static final Map<Character, String> OTHER_GLYPHS = new HashMap<Character, String>();

    static {
        // CONSONANTS
        CONSONANTS.put('ക', "I");
        CONSONANTS.put('ഖ', "J");
        CONSONANTS.put('ഗ', "K");
        CONSONANTS.put('ഘ', "L");
        CONSONANTS.put('ങ', "M");
        CONSONANTS.put('ച', "N");
        CONSONANTS.put('ഛ', "O");
        CONSONANTS.put('ജ', "P");
        CONSONANTS.put('ഝ', "Q");
        CONSONANTS.put('ഞ', "R");
        CONSONANTS.put('ട', "S");
        CONSONANTS.put('ഠ', "T");
        CONSONANTS.put('ഡ', "U");
        CONSONANTS.put('ഢ', "V");
        CONSONANTS.put('ണ', "W");
        CONSONANTS.put('ത', "X");
        CONSONANTS.put('ഥ', "Y");
        CONSONANTS.put('ദ', "Z");
        CONSONANTS.put('ധ', "[");
        CONSONANTS.put('ന', "\\");
        CONSONANTS.put('പ', "]");
        CONSONANTS.put('ഫ', "^");
        CONSONANTS.put('ബ', "_");
        CONSONANTS.put('ഭ', "`");
        CONSONANTS.put('മ', "a");
        CONSONANTS.put('യ', "b");
        CONSONANTS.put('ര', "c");
        CONSONANTS.put('റ', "d");
        CONSONANTS.put('ല', "e");
        CONSONANTS.put('ള', "f");
        CONSONANTS.put('ഴ', "g");
        CONSONANTS.put('വ', "h");
        CONSONANTS.put('ശ', "i");
        CONSONANTS.put('ഷ', "j");
        CONSONANTS.put('സ', "k");
        CONSONANTS.put('ഹ', "l");

        // VOWELS
        VOWELS.put('അ', "A");
        VOWELS.put('ആ', "B");
        VOWELS.put('ഇ', "C");
        VOWELS.put('ഈ', "Cu");
        VOWELS.put('ഉ', "D");
        VOWELS.put('ഊ', "Du");
        VOWELS.put('ഋ', "E");
        VOWELS.put('എ', "F");
        VOWELS.put('ഏ', "G");
        VOWELS.put('ഐ', "sF");
        VOWELS.put('ഒ', "H");
        VOWELS.put('ഓ', "Hm");
        VOWELS.put('ഔ', "Hu");

        // SIGNS: [pre, post]
        SIGNS.put('ാ', new String[]{"", "m"});
        SIGNS.put('ി', new String[]{"", "n"});
        SIGNS.put('ീ', new String[]{"", "o"});
        SIGNS.put('ു', new String[]{"", "p"});
        SIGNS.put('ൂ', new String[]{"", "q"});
        SIGNS.put('ൃ', new String[]{"", "r"});
        SIGNS.put('ൄ', new String[]{"", "r"});
        SIGNS.put('െ', new String[]{"s", ""});
        SIGNS.put('േ', new String[]{"t", ""});
        SIGNS.put('ൈ', new String[]{"ss", ""});
        SIGNS.put('ൊ', new String[]{"s", "m"});
        SIGNS.put('ോ', new String[]{"t", "m"});
        SIGNS.put('ൌ', new String[]{"s", "u"});
        SIGNS.put('ൗ', new String[]{"", "u"});

        // MODIFIERS
        MODIFIERS.put('ം', "w");
        MODIFIERS.put('ഃ', "x");
        MODIFIERS.put(VIRAMA, "v");

        // CHILLUS
        CHILLUS.put('ൺ', "\u00AC"); // ¬
        CHILLUS.put('ൻ', "\u00B3"); // ³
        CHILLUS.put('ർ', "\u00C0"); // À
        CHILLUS.put('ൽ', "\u00C2"); // Â
        CHILLUS.put('ൾ', "\u00C4"); // Ä
        CHILLUS.put('ൿ', "Iv");

        // CONJUNCTS ('ണ്ട' is handled dynamically via ndaGlyph)
        CONJUNCTS.put("ക്ക", "\u00A1"); // ¡
        CONJUNCTS.put("ക്ല", "\u00A2"); // ¢
        CONJUNCTS.put("ക്ഷ", "\u00A3"); // £
        CONJUNCTS.put("ഗ്ഗ", "\u00A4"); // ¤
        CONJUNCTS.put("ഗ്ല", "\u00A5"); // ¥
        CONJUNCTS.put("ങ്ക", "\u00A6"); // ¦
        CONJUNCTS.put("ങ്ങ", "\u00A7"); // §
        CONJUNCTS.put("ച്ച", "\u00A8"); // ¨
        CONJUNCTS.put("ഞ്ച", "\u00A9"); // ©
        CONJUNCTS.put("ഞ്ഞ", "\u00AA"); // ª
        CONJUNCTS.put("ട്ട", "\u00AB"); // «
        CONJUNCTS.put("ണ്ട", null);
        CONJUNCTS.put("ണ്ണ", "\u00AE"); // ®
        CONJUNCTS.put("ത്ത", "\u00AF"); // ¯
        CONJUNCTS.put("ത്ഥ", "\u00B0"); // °
        CONJUNCTS.put("ദ്ദ", "\u00B1"); // ±
        CONJUNCTS.put("ദ്ധ", "\u00B2"); // ²
        CONJUNCTS.put("ന്ത", "\u00B4"); // ´
        CONJUNCTS.put("ന്ദ", "\u00B5"); // µ
        CONJUNCTS.put("ന്ന", "\u00B6"); // ¶
        CONJUNCTS.put("ന്മ", "\u00B7"); // ·
        CONJUNCTS.put("പ്പ", "\u00B8"); // ¸
        CONJUNCTS.put("പ്ല", "\u00B9"); // ¹
        CONJUNCTS.put("ബ്ബ", "\u00BA"); // º
        CONJUNCTS.put("ബ്ല", "\u00BB"); // »
        CONJUNCTS.put("മ്പ", "\u00BC"); // ¼
        CONJUNCTS.put("മ്മ", "\u00BD"); // ½
        CONJUNCTS.put("മ്ല", "\u00BE"); // ¾
        CONJUNCTS.put("യ്യ", "\u00BF"); // ¿
        CONJUNCTS.put("ല്ല", "\u00C3"); // Ã
        CONJUNCTS.put("ള്ള", "\u00C5"); // Å
        CONJUNCTS.put("വ്വ", "\u00C6"); // Æ
        CONJUNCTS.put("ശ്ല", "\u00C7"); // Ç
        CONJUNCTS.put("ശ്ശ", "\u00C8"); // È
        CONJUNCTS.put("സ്ല", "\u00C9"); // É
        CONJUNCTS.put("സ്സ", "\u00CA"); // Ê
        CONJUNCTS.put("ഹ്ല", "\u00CB"); // Ë
        CONJUNCTS.put("സ്റ്റ", "\u00CC"); // Ì
        CONJUNCTS.put("ഡ്ഡ", "\u00CD"); // Í
        CONJUNCTS.put("ക്ട", "\u00CE"); // Î
        CONJUNCTS.put("ബ്ധ", "\u00CF"); // Ï
        CONJUNCTS.put("ബ്ദ", "\u00D0"); // Ð
        CONJUNCTS.put("ച്ഛ", "\u00D1"); // Ñ
        CONJUNCTS.put("ഹ്മ", "\u00D2"); // Ò
        CONJUNCTS.put("ഹ്ന", "\u00D3"); // Ó
        CONJUNCTS.put("ന്ധ", "\u00D4"); // Ô
        CONJUNCTS.put("ത്സ", "\u00D5"); // Õ
        CONJUNCTS.put("ജ്ജ", "\u00D6"); // Ö
        CONJUNCTS.put("ണ്മ", "\u00D7"); // ×
        CONJUNCTS.put("സ്ഥ", "\u00D8"); // Ø
        CONJUNCTS.put("ന്ഥ", "\u00D9"); // Ù
        CONJUNCTS.put("ജ്ഞ", "\u00DA"); // Ú
        CONJUNCTS.put("ത്ഭ", "\u00DB"); // Û
        CONJUNCTS.put("ഗ്മ", "\u00DC"); // Ü
        CONJUNCTS.put("ശ്ച", "\u00DD"); // Ý
        CONJUNCTS.put("ണ്ഡ", "\u00DE"); // Þ
        CONJUNCTS.put("ത്മ", "\u00DF"); // ß
        CONJUNCTS.put("ക്ത", "\u00E0"); // à
        CONJUNCTS.put("ഗ്ന", "\u00E1"); // á
        CONJUNCTS.put("ന്റ", "\u00E2"); // â
        CONJUNCTS.put("ഷ്ട", "\u00E3"); // ã
        CONJUNCTS.put("റ്റ", "\u00E4"); // ä
        CONJUNCTS.put("ല്പ", "\u00E5"); // å

        // POST_BASE
        POST_BASE.put('യ', "y");
        POST_BASE.put('വ', "z");

        // GLYPH_TO_UNICODE (reverse of CONSONANTS + CONJUNCTS + extra legacy glyphs)
        for (Map.Entry<Character, String> entry : CONSONANTS.entrySet()) {
            String glyph = entry.getValue();
            if (glyph != null && glyph.length() == 1) {
                GLYPH_TO_UNICODE.put(glyph.charAt(0), String.valueOf(entry.getKey()));
            }
        }
        for (Map.Entry<String, String> entry : CONJUNCTS.entrySet()) {
            String glyph = entry.getValue();
            if (glyph != null && glyph.length() == 1) {
                GLYPH_TO_UNICODE.put(glyph.charAt(0), entry.getKey());
            }
        }
        GLYPH_TO_UNICODE.put(NDA_ML, "ണ്ട");
        GLYPH_TO_UNICODE.put(NDA_FML, "ണ്ട");
        GLYPH_TO_UNICODE.put('\u00C1', "റ്റ"); // Á
        GLYPH_TO_UNICODE.put('\u00E6', "കു"); // æ
        GLYPH_TO_UNICODE.put('\u00E7', "ക്കു"); // ç
        GLYPH_TO_UNICODE.put('\u00E8', "ങ്കു"); // è
        GLYPH_TO_UNICODE.put('\u00E9', "ണു"); // é
        GLYPH_TO_UNICODE.put('\u00EA', "രു"); // ê
        GLYPH_TO_UNICODE.put('\u00EB', "നു"); // ë
        GLYPH_TO_UNICODE.put('\u00EC', "ന്നു"); // ì
        GLYPH_TO_UNICODE.put('\u00ED', "യ്ക്ക"); // í

        // VOWEL_GLYPHS
        VOWEL_GLYPHS.put('A', "അ");
        VOWEL_GLYPHS.put('B', "ആ");
        VOWEL_GLYPHS.put('C', "ഇ");
        VOWEL_GLYPHS.put('D', "ഉ");
        VOWEL_GLYPHS.put('E', "ഋ");
        VOWEL_GLYPHS.put('F', "എ");
        VOWEL_GLYPHS.put('G', "ഏ");
        VOWEL_GLYPHS.put('H', "ഒ");

        // VOWEL_LENGTHENED
        VOWEL_LENGTHENED.put("Cu", "ഈ");
        VOWEL_LENGTHENED.put("Du", "ഊ");
        VOWEL_LENGTHENED.put("Hm", "ഓ");
        VOWEL_LENGTHENED.put("Hu", "ഔ");

        // POST_GLYPHS
        POST_GLYPHS.put('m', "ാ");
        POST_GLYPHS.put('n', "ി");
        POST_GLYPHS.put('o', "ീ");
        POST_GLYPHS.put('p', "ു");
        POST_GLYPHS.put('q', "ൂ");
        POST_GLYPHS.put('r', "ൃ");
        POST_GLYPHS.put('u', "ൗ");

        // POST_BASE_GLYPHS
        POST_BASE_GLYPHS.put('y', "്യ");
        POST_BASE_GLYPHS.put('z', "്വ");
        POST_BASE_GLYPHS.put('|', "്യു");
        POST_BASE_GLYPHS.put('}', "്യൂ");

        // OTHER_GLYPHS
        OTHER_GLYPHS.put('v', String.valueOf(VIRAMA));
        OTHER_GLYPHS.put('w', "ം");
        OTHER_GLYPHS.put('x', "ഃ");
        OTHER_GLYPHS.put('\u00AC', "ൺ"); // ¬
        OTHER_GLYPHS.put('\u00B3', "ൻ"); // ³
        OTHER_GLYPHS.put('\u00C0', "ർ"); // À
        OTHER_GLYPHS.put('\u00C2', "ൽ"); // Â
        OTHER_GLYPHS.put('\u00C4', "ൾ"); // Ä
        OTHER_GLYPHS.put('\u00FE', "-");  // þ
        OTHER_GLYPHS.put('-', "");
    }

    private MalayalamFontConverter() {
    }

    private static boolean isConsonant(char ch) {
        return CONSONANTS.containsKey(ch);
    }

    private static String ndaGlyph(String encoding, boolean forDisplay) {
        return (ENCODING_FML.equals(encoding) || forDisplay)
                ? String.valueOf(NDA_FML)
                : String.valueOf(NDA_ML);
    }

    private static String conjunctGlyph(String cluster, String encoding, boolean forDisplay) {
        if ("ണ്ട".equals(cluster)) {
            return ndaGlyph(encoding, forDisplay);
        }
        return CONJUNCTS.get(cluster);
    }

    private static boolean hasConjunct(char a, char b) {
        String key = new StringBuilder(3).append(a).append(VIRAMA).append(b).toString();
        return CONJUNCTS.containsKey(key);
    }

    public static String normalize(String text) {
        if (text == null || text.isEmpty()) {
            return "";
        }
        String n = Normalizer.normalize(text, Normalizer.Form.NFC);
        n = n.replace("ണ്\u200D", "ൺ")
                .replace("ന്\u200D", "ൻ")
                .replace("ര്\u200D", "ർ")
                .replace("ല്\u200D", "ൽ")
                .replace("ള്\u200D", "ൾ")
                .replace("ക്\u200D", "ൿ")
                .replace("ൻ്റ", "ന്റ")
                .replace("ൻറ്", "ന്റ്")
                .replace("ൌ", "ൌ");

        StringBuilder sb = null;
        int len = n.length();
        for (int i = 0; i < len; i++) {
            char c = n.charAt(i);
            if (c >= '\u0D66' && c <= '\u0D6F') {
                if (sb == null) {
                    sb = new StringBuilder(len);
                    sb.append(n, 0, i);
                }
                sb.append((char) ('0' + (c - '\u0D66')));
            } else if (sb != null) {
                sb.append(c);
            }
        }
        return sb != null ? sb.toString() : n;
    }

    private static List<String> segment(List<Character> consonants, String encoding, boolean forDisplay) {
        List<String> units = new ArrayList<String>();
        int i = 0;
        int size = consonants.size();
        while (i < size) {
            boolean taken = false;
            int maxLen = Math.min(MAX_CONJUNCT, size - i);
            for (int len = maxLen; len > 1; len--) {
                StringBuilder cluster = new StringBuilder(len * 2 - 1);
                for (int k = 0; k < len; k++) {
                    if (k > 0) {
                        cluster.append(VIRAMA);
                    }
                    cluster.append(consonants.get(i + k));
                }
                String glyph = conjunctGlyph(cluster.toString(), encoding, forDisplay);
                if (glyph != null) {
                    units.add(glyph);
                    i += len;
                    taken = true;
                    break;
                }
            }
            if (!taken) {
                units.add(CONSONANTS.get(consonants.get(i)));
                i++;
            }
        }
        return units;
    }

    public static String toFml(String text) {
        return toLegacy(text, ENCODING_FML, false);
    }

    public static String toMl(String text) {
        return toLegacy(text, ENCODING_ML, false);
    }

    public static String toLegacy(String text, String encoding) {
        return toLegacy(text, encoding, false);
    }

    public static String toLegacy(String text, String encoding, boolean forDisplay) {
        if (text == null || text.isEmpty()) {
            return "";
        }
        String enc = (encoding == null) ? ENCODING_ML : encoding;
        String t = normalize(text);
        int len = t.length();
        StringBuilder out = new StringBuilder(len);

        int i = 0;
        while (i < len) {
            char ch = t.charAt(i);

            if (isConsonant(ch)) {
                List<Character> cons = new ArrayList<Character>();
                cons.add(ch);
                int j = i + 1;
                while (j + 1 < len && t.charAt(j) == VIRAMA && isConsonant(t.charAt(j + 1))) {
                    cons.add(t.charAt(j + 1));
                    j += 2;
                }

                String pre = "";
                String post = "";
                if (j < len) {
                    String[] sign = SIGNS.get(t.charAt(j));
                    if (sign != null) {
                        pre = sign[0];
                        post = sign[1];
                        j++;
                    }
                }

                String postBase = "";
                boolean rakar = false;
                if (cons.size() > 1) {
                    char last = cons.get(cons.size() - 1);
                    char prev = cons.get(cons.size() - 2);
                    if (POST_BASE.containsKey(last) && !hasConjunct(prev, last)) {
                        postBase = POST_BASE.get(last);
                        cons.remove(cons.size() - 1);
                    }
                }
                if (cons.size() > 1 && cons.get(cons.size() - 1) == RA) {
                    cons.remove(cons.size() - 1);
                    rakar = true;
                }

                List<String> units = segment(cons, enc, forDisplay);
                int lastIdx = units.size() - 1;
                for (int k = 0; k < lastIdx; k++) {
                    out.append(units.get(k)).append('v');
                }
                out.append(pre);
                if (rakar) {
                    out.append(RAKAR);
                }
                out.append(units.get(lastIdx));
                out.append(postBase);
                out.append(post);
                i = j;
                continue;
            }

            if (VOWELS.containsKey(ch)) {
                out.append(VOWELS.get(ch));
            } else if (SIGNS.containsKey(ch)) {
                String[] sign = SIGNS.get(ch);
                out.append(sign[0]).append(sign[1]);
            } else if (MODIFIERS.containsKey(ch)) {
                out.append(MODIFIERS.get(ch));
            } else if (CHILLUS.containsKey(ch)) {
                out.append(CHILLUS.get(ch));
            } else if (ch == ZWJ || ch == ZWNJ) {
                // Skip joiners in legacy output
            } else if (ch == '-') {
                out.append('\u00FE'); // þ
            } else if (ch == '\u2018') { // ‘
                out.append('"');
            } else if (ch == '\u2019') { // ’
                out.append('\'');
            } else {
                out.append(ch);
            }
            i++;
        }
        return out.toString();
    }

    public static String fromLegacy(String text) {
        if (text == null || text.isEmpty()) {
            return "";
        }
        int len = text.length();
        StringBuilder out = new StringBuilder(len);

        int i = 0;
        while (i < len) {
            StringBuilder preBuf = null;
            boolean rakar = false;
            int j = i;
            while (j < len) {
                char c = text.charAt(j);
                if (c == RAKAR) {
                    rakar = true;
                    j++;
                } else if (c == 's' || c == 't') {
                    if (preBuf == null) {
                        preBuf = new StringBuilder(2);
                    }
                    preBuf.append(c);
                    j++;
                } else {
                    break;
                }
            }
            String pre = (preBuf != null) ? preBuf.toString() : "";
            boolean hasBase = j < len;
            char base = hasBase ? text.charAt(j) : '\0';

            if ("s".equals(pre) && !rakar && hasBase && base == 'F') {
                out.append("ഐ");
                i = j + 1;
                continue;
            }

            if (hasBase && GLYPH_TO_UNICODE.containsKey(base)) {
                StringBuilder syl = new StringBuilder(GLYPH_TO_UNICODE.get(base));
                j++;
                if (rakar) {
                    syl.append("്ര");
                }
                while (j < len && POST_BASE_GLYPHS.containsKey(text.charAt(j))) {
                    syl.append(POST_BASE_GLYPHS.get(text.charAt(j)));
                    j++;
                }
                char next = (j < len) ? text.charAt(j) : '\0';
                if ("s".equals(pre) && j < len && next == 'm') {
                    syl.append("ൊ");
                    j++;
                } else if ("t".equals(pre) && j < len && next == 'm') {
                    syl.append("ോ");
                    j++;
                } else if ("s".equals(pre) && j < len && next == 'u') {
                    syl.append("ൌ");
                    j++;
                } else if ("s".equals(pre)) {
                    syl.append("െ");
                } else if ("t".equals(pre)) {
                    syl.append("േ");
                } else if ("ss".equals(pre)) {
                    syl.append("ൈ");
                } else if (!pre.isEmpty()) {
                    syl.append(pre);
                }
                out.append(syl);
                i = j;
                continue;
            }

            if (!pre.isEmpty() || rakar) {
                out.append(text, i, j);
                i = j;
                continue;
            }

            if (i + 1 < len) {
                String two = text.substring(i, i + 2);
                String lengthened = VOWEL_LENGTHENED.get(two);
                if (lengthened != null) {
                    out.append(lengthened);
                    i += 2;
                    continue;
                }
            }

            char ch = text.charAt(i);
            if (VOWEL_GLYPHS.containsKey(ch)) {
                out.append(VOWEL_GLYPHS.get(ch));
            } else if (POST_GLYPHS.containsKey(ch)) {
                out.append(POST_GLYPHS.get(ch));
            } else if (POST_BASE_GLYPHS.containsKey(ch)) {
                out.append(POST_BASE_GLYPHS.get(ch));
            } else if (OTHER_GLYPHS.containsKey(ch)) {
                out.append(OTHER_GLYPHS.get(ch));
            } else {
                out.append(ch);
            }
            i++;
        }
        return Normalizer.normalize(out.toString(), Normalizer.Form.NFC);
    }

    /**
     * Checks whether a font path/name looks like an FML legacy font.
     */
    public static boolean isFmlFontPath(String fontPath) {
        if (fontPath == null || fontPath.isEmpty()) {
            return false;
        }
        String lower = fontPath.toLowerCase();
        return lower.contains("fml");
    }

    /**
     * Checks whether a font path/name looks like an ML / ML-TT / MLKV legacy font
     * (excluding Unicode MLU fonts and Scribe fonts).
     */
    public static boolean isMlLegacyFontPath(String fontPath) {
        if (fontPath == null || fontPath.isEmpty()) {
            return false;
        }
        String lower = fontPath.toLowerCase();
        int slash = Math.max(lower.lastIndexOf('/'), lower.lastIndexOf('\\'));
        String fileName = (slash >= 0) ? lower.substring(slash + 1) : lower;
        if (fileName.startsWith("mlu") || fileName.startsWith("scribe")) {
            return false;
        }
        return fileName.startsWith("ml-tt")
                || fileName.startsWith("mltt")
                || fileName.startsWith("mlkv")
                || fileName.startsWith("ml-kv")
                || fileName.startsWith("ml-")
                || fileName.startsWith("ml_");
    }

    /**
     * Checks whether a font path/name looks like any legacy Malayalam font.
     */
    public static boolean isAnyLegacyMalayalamFontPath(String fontPath) {
        if (isFmlFontPath(fontPath) || isMlLegacyFontPath(fontPath)) {
            return true;
        }
        if (fontPath == null || fontPath.isEmpty()) {
            return false;
        }
        String lower = fontPath.toLowerCase();
        return lower.contains("mvm-") || lower.contains("mvm(") || lower.contains("scribe-ml") || lower.contains("scribe(");
    }
}
