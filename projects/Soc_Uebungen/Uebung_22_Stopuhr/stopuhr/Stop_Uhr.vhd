-- ============================================================================
-- STOPPUHR - VOLLSTÄNDIG KOMMENTIERTE VERSION FÜR PRÜFUNGSVORBEREITUNG
-- ============================================================================
-- Diese Stoppuhr zeigt Zeit im Format MM:SS.HH (Minuten:Sekunden.Hundertstel)
-- auf 4 Siebensegment-Anzeigen (LED1-LED4)
-- ============================================================================

-- LIBRARY DECLARATIONS
-- ============================================================================
library IEEE;
-- IEEE Standard Library für VHDL - enthält Standard-Datentypen und Funktionen

use IEEE.STD_LOGIC_1164.ALL;
-- STD_LOGIC_1164: Definiert std_logic (9-wertige Logik: '0', '1', 'Z', 'U', etc.)
--                 std_logic_vector für mehrbitige Signale
--                 WICHTIG: std_logic ist NICHT gleich boolean!

use work.FHWN_package.ALL;
-- FHWN_package: Eigene Bibliothek mit vordefinierten Komponenten:
--               - RS_FF (RS-Flip-Flop)
--               - pre_scaler (Frequenzteiler)
--               - counter_modulo_N (Modulo-Counter)
--               - decoder_7_segment (7-Segment-Decoder)
-- ============================================================================

-- ENTITY DECLARATION (Schnittstelle des Moduls)
-- ============================================================================
entity Stop_Uhr is 
    port (
        -- EINGÄNGE (Inputs):
        -- ------------------
        clk   : in  std_logic;
        -- clk: Systemtakt (Clock) - typischerweise 8 MHz
        --      Jede steigende Flanke (rising_edge) ist ein Taktzyklus
        --      Synchronisiert alle sequenziellen Schaltungen
        
        Start : in  std_logic;
        -- Start: Start-Button Eingang
        --        '1' = Button gedrückt, '0' = nicht gedrückt
        --        Aktiviert die Stoppuhr (setzt RS-Flip-Flop)
        
        Stop  : in  std_logic;
        -- Stop: Stop-Button Eingang
        --       '1' = Button gedrückt, '0' = nicht gedrückt
        --       Stoppt die Stoppuhr und resettet alle Counter
        
        -- AUSGÄNGE (Outputs):
        -- --------------------
        LED1  : out std_logic_vector(6 downto 0);  
        -- LED1: 7-Bit Ausgang für Hundertstel-Sekunden Anzeige
        --       Format: "gfedcba" (7 Segmente eines 7-Segment-Displays)
        --       Beispiel: "0111111" = 0, "0000110" = 1, etc.
        --       Zeigt Werte 0-9 (Hundertstel Sekunden)
        
        LED2  : out std_logic_vector(6 downto 0);  
        -- LED2: 7-Bit Ausgang für Zehntel-Sekunden Anzeige
        --       Zeigt Werte 0-9 (Zehntel Sekunden)
        
        LED3  : out std_logic_vector(6 downto 0);  
        -- LED3: 7-Bit Ausgang für Sekunden Anzeige
        --       Zeigt Werte 0-9 (Sekunden)
        
        LED4  : out std_logic_vector(6 downto 0)   
        -- LED4: 7-Bit Ausgang für Zehner-Sekunden Anzeige
        --       Zeigt Werte 0-5 (Zehner Sekunden)
        --       Zusammen mit LED3: 00-59 Sekunden möglich
    );
end Stop_Uhr;
-- ============================================================================

-- ARCHITECTURE (Innere Struktur und Funktionalität)
-- ============================================================================
architecture Structure of Stop_Uhr is
    
    -- ========================================================================
    -- INTERNE SIGNALE (Internal Signals)
    -- ========================================================================
    -- Signale verbinden die verschiedenen Komponenten miteinander
    -- Sie sind NICHT nach außen sichtbar (nur intern)
    
    -- Steuerungssignale:
    -- ------------------
    signal Run : std_logic;  
    -- Run: Output vom RS-Flip-Flop (IC1)
    --      '1' = Stoppuhr läuft (Start wurde gedrückt)
    --      '0' = Stoppuhr ist gestoppt (Stop wurde gedrückt oder initial)
    --      Steuert ob Prescaler und Counter aktiv sind
    
    signal CE_H : std_logic;  
    -- CE_H: Count Enable für Hundertstel-Counter (IC3)
    --       Kommt vom Prescaler (IC2) Output TC
    --       Wird '1' alle 10ms (100 Hz) wenn Run='1'
    --       Aktiviert IC3 zum Zählen
    
    signal CE_Z : std_logic;  
    -- CE_Z: Count Enable für Zehntel-Counter (IC5)
    --       Kommt vom Hundertstel-Counter (IC3) Output TC
    --       Wird '1' wenn Hundertstel-Counter von 9 auf 0 geht
    --       Aktiviert IC5 zum Zählen
    
    signal CE_S : std_logic;  
    -- CE_S: Count Enable für Sekunden-Counter (IC7)
    --       Kommt vom Zehntel-Counter (IC5) Output TC
    --       Wird '1' wenn Zehntel-Counter von 9 auf 0 geht
    --       Aktiviert IC7 zum Zählen
    
    signal CE_S10 : std_logic; 
    -- CE_S10: Count Enable für Zehner-Counter (IC9)
    --         Kommt vom Sekunden-Counter (IC7) Output TC
    --         Wird '1' wenn Sekunden-Counter von 9 auf 0 geht
    --         Aktiviert IC9 zum Zählen
    
    -- Counter Ausgänge (4-Bit BCD Werte):
    -- ------------------------------------
    signal Count_Hundertstel : std_logic_vector(3 downto 0);  
    -- Count_Hundertstel: Aktueller Wert des Hundertstel-Counters
    --                    Binär: "0000" (0) bis "1001" (9)
    --                    Wird 100x pro Sekunde aktualisiert (wenn läuft)
    --                    Geht von 0→1→2→...→9→0 (zyklisch)
    
    signal Count_Zehntel : std_logic_vector(3 downto 0);     
    -- Count_Zehntel: Aktueller Wert des Zehntel-Counters
    --                 Binär: "0000" (0) bis "1001" (9)
    --                 Wird 10x pro Sekunde aktualisiert
    --                 Erhöht sich wenn Hundertstel von 9→0 geht
    
    signal Count_Sekunden : std_logic_vector(3 downto 0);    
    -- Count_Sekunden: Aktueller Wert des Sekunden-Counters
    --                 Binär: "0000" (0) bis "1001" (9)
    --                 Wird 1x pro Sekunde aktualisiert
    --                 Erhöht sich wenn Zehntel von 9→0 geht
    
    signal Count_Zehner : std_logic_vector(3 downto 0);      
    -- Count_Zehner: Aktueller Wert des Zehner-Counters
    --               Binär: "0000" (0) bis "0101" (5)
    --               Wird alle 10 Sekunden aktualisiert
    --               Erhöht sich wenn Sekunden von 9→0 geht
    --               Max = 5, damit max. 59 Sekunden (5*10 + 9 = 59)
    
    -- Reset Signal:
    -- -------------
    signal res_combined : std_logic;
    -- res_combined: Kombiniertes Reset-Signal für alle Counter
    --               '1' = Reset aktiv (alle Counter auf 0)
    --               '0' = Normalbetrieb
    --               Wird aktiv wenn Run='0' (Stop gedrückt)
    -- ========================================================================
    
begin
    -- ========================================================================
    -- SIGNAL ZUWEISUNGEN (Concurrent Assignments)
    -- ========================================================================
    -- Diese Zuweisungen laufen parallel (gleichzeitig), nicht sequenziell!
    
    -- Reset-Logik:
    -- ------------
    res_combined <= not Run;  
    -- res_combined wird '1' wenn Run='0' (Stop-Button wurde gedrückt)
    -- Dies resettet alle Counter auf 0
    -- WICHTIG: "not Run" bedeutet: wenn Stopuhr gestoppt, dann Reset aktiv
    --          Wenn Stopuhr läuft (Run='1'), dann Reset inaktiv (res_combined='0')
    -- LOGIK-TABELLE:
    --   Run='0' (gestoppt) → res_combined='1' (Reset aktiv) → Alle Counter=0
    --   Run='1' (läuft)    → res_combined='0' (Reset inaktiv) → Counter zählen normal
    -- PRAKTISCHES BEISPIEL:
    --   Start gedrückt → Run='1' → res_combined='0' → Counter können zählen
    --   Stop gedrückt → Run='0' → res_combined='1' → Alle Counter → 0
    -- WARUM NICHT DIREKT Run VERWENDEN?
    --   Counter haben Reset-Eingang der '1' = Reset bedeutet
    --   Run='0' bedeutet "gestoppt", also müssen wir invertieren: not Run
    --   Alternative wäre: res_combined <= Run; aber dann müssten Counter invertieren
    --   Aktuelle Lösung ist klarer: res_combined='1' bedeutet immer Reset
    -- WAS PASSIERT BEI RESET?
    --   res_combined='1' → Alle Counter (IC3, IC5, IC7, IC9) werden auf 0 gesetzt
    --   Prescaler wird NICHT resettet (res='0' bei IC2)
    --   Warum? Prescaler soll kontinuierlich laufen, Counter sollen zurückgesetzt werden
    -- VISUELLES BEISPIEL:
    --   Vor Reset: 00:23.47 (Hundertstel=4, Zehntel=7, Sekunden=3, Zehner=2)
    --   Stop gedrückt → Run='0' → res_combined='1'
    --   Nach Reset: 00:00.00 (alle Counter=0, sauberer Start)
    -- ========================================================================
    
    -- ========================================================================
    -- KOMPONENTEN INSTANZIIERUNG (Component Instantiations)
    -- ========================================================================
    -- Jede Komponente wird mit port map verbunden
    -- Die Reihenfolge ist wichtig für das Verständnis des Signalflusses
    
    -- ------------------------------------------------------------------------
    -- IC1: RS-FLIP-FLOP (Set-Reset Flip-Flop)
    -- ------------------------------------------------------------------------
    -- ZWECK: Speichert den Zustand der Stoppuhr (läuft/gestoppt)
    --        Wie ein Ein/Aus-Schalter mit Gedächtnis
    IC1 : RS_FF
        port map (
            clk => clk,
            -- clk: Systemtakt - RS-FF reagiert auf steigende Taktflanke
            
            S   => Start,  
            -- S (Set): Start-Button Eingang
            --          Wenn S='1' bei steigender Taktflanke → Q wird '1'
            --          Setzt die Stoppuhr auf "läuft"
            
            R   => Stop,   
            -- R (Reset): Stop-Button Eingang
            --            Wenn R='1' bei steigender Taktflanke → Q wird '0'
            --            Stoppt die Stoppuhr
            --            WICHTIG: Reset ist dominant! Wenn R='1', wird Q='0'
            --                     auch wenn S='1' gleichzeitig
            
            Q   => Run     
            -- Q (Output): Run-Signal
            --             '1' = Stoppuhr läuft (Start wurde gedrückt)
            --             '0' = Stoppuhr gestoppt (Stop wurde gedrückt)
            --             Speichert den Zustand bis zum nächsten Button-Druck
        );
    -- VERHALTEN (Wahrheitstabelle):
    --   Start='1', Stop='0' → Run='1' (läuft)
    --   Start='0', Stop='1' → Run='0' (gestoppt)
    --   Start='1', Stop='1' → Run='0' (Reset dominant!)
    --   Start='0', Stop='0' → Run bleibt wie vorher (Speicher)
    -- PRAKTISCHES BEISPIEL:
    --   1. Initial: Run='0' (gestoppt)
    --   2. Start gedrückt (1 Takt lang '1') → Run='1' (läuft)
    --   3. Start losgelassen → Run bleibt '1' (Speicher!)
    --   4. Stop gedrückt (1 Takt lang '1') → Run='0' (gestoppt)
    --   5. Stop losgelassen → Run bleibt '0' (Speicher!)
    -- WARUM RS-FF STATT EINFACHER LOGIK?
    --   RS-FF speichert Zustand (läuft/gestoppt)
    --   Ohne RS-FF: Button muss dauerhaft gedrückt bleiben
    --   Mit RS-FF: Einmal drücken genügt, Zustand bleibt erhalten
    -- WARUM RESET DOMINANT?
    --   Sicherheit: Stop hat immer Vorrang
    --   Verhindert ungewolltes Weiterlaufen wenn beide Buttons gleichzeitig gedrückt
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC2: PRESCALER (Frequenzteiler)
    -- ------------------------------------------------------------------------
    -- ZWECK: Teilt die hohe Systemtaktfrequenz (8 MHz) auf 100 Hz herunter
    --        Warum? 8 MHz ist zu schnell für eine Stoppuhr
    --        Wir brauchen genau 100 Impulse pro Sekunde (für Hundertstel)
    IC2 : pre_scaler
        generic map (divider => 80000)  
        -- divider: Teilerfaktor = 80000
        --          Prescaler zählt von 0 bis 79999, dann gibt er einen Impuls
        --          Berechnung: 8.000.000 Hz ÷ 80.000 = 100 Hz
        --          Das bedeutet: 100 Impulse pro Sekunde
        --          Jeder Impuls = 1/100 Sekunde = 10 ms = 1 Hundertstel Sekunde
        
        port map (
            clk => clk,
            -- clk: Systemtakt (8 MHz)
            --      Prescaler zählt bei jeder steigenden Taktflanke
            
            res => '0',
            -- res: Reset-Eingang (hier immer '0' = inaktiv)
            --      Prescaler wird nie zurückgesetzt
            --      Warum? Wir wollen kontinuierlich teilen, nicht resetten
            
            CE  => Run,      
            -- CE (Count Enable): Steuert ob Prescaler zählt
            --                    '1' = zählt (wenn Stoppuhr läuft)
            --                    '0' = zählt nicht (wenn Stoppuhr gestoppt)
            --                    WICHTIG: Nur wenn Run='1', gibt Prescaler Impulse
            --                             Wenn Run='0', bleibt TC='0'
            
            TC  => CE_H      
            -- TC (Terminal Count): Ausgang des Prescalers
            --                      '1' = Prescaler hat Maximum erreicht (Impuls)
            --                      '0' = Prescaler zählt noch
            --                      Wird alle 10 ms (100x pro Sekunde) '1' wenn Run='1'
            --                      Dieser Impuls aktiviert den Hundertstel-Counter
        );
    -- FUNKTIONSWEISE:
    --   1. Prescaler hat internen Counter (0 bis 79999)
    --   2. Bei jedem Clock-Tick (wenn CE='1'): Counter++
    --   3. Wenn Counter = 79999: TC='1' für einen Takt, Counter zurück auf 0
    --   4. Ergebnis: TC pulsiert mit 100 Hz (100x pro Sekunde)
    -- TIMING (Detaillierte Berechnung):
    --   Systemtakt: 8.000.000 Hz = 125 ns Periodendauer
    --   Prescaler Output: 100 Hz = 10.000.000 ns = 10 ms Periodendauer
    --   80.000 Takte Systemtakt = 1 Prescaler-Impuls
    -- PRAKTISCHES BEISPIEL:
    --   Takt 0:     Prescaler Counter = 0, TC = '0'
    --   Takt 1-79998: Prescaler Counter++, TC = '0'
    --   Takt 79999: Prescaler Counter = 79999, TC = '0'
    --   Takt 80000: Prescaler Counter = 0, TC = '1' (für 1 Takt!)
    --   Takt 80001: Prescaler Counter = 1, TC = '0'
    --   ... und so weiter
    -- WARUM 80000 UND NICHT 8000?
    --   8 MHz ÷ 8000 = 1000 Hz (zu schnell!)
    --   8 MHz ÷ 80000 = 100 Hz (richtig für Hundertstel)
    --   Berechnung: 100 Hundertstel/Sekunde = 100 Hz
    -- WARUM NICHT DIREKT 100 Hz CLOCK VERWENDEN?
    --   FPGA hat nur einen Systemtakt (8 MHz)
    --   Prescaler ermöglicht verschiedene Frequenzen aus einem Takt
    --   Flexibler: Kann divider ändern ohne Hardware zu ändern
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC3: HUNDERTSTEL-COUNTER (Modulo-10 Counter)
    -- ------------------------------------------------------------------------
    -- ZWECK: Zählt Hundertstel-Sekunden von 0 bis 9
    --        Wird 100x pro Sekunde aktualisiert (wenn läuft)
    IC3 : counter_modulo_N
        port map (
            clk    => clk,
            -- clk: Systemtakt (8 MHz)
            --      Counter reagiert auf steigende Taktflanke
            
            res    => res_combined,  
            -- res: Reset-Eingang
            --      '1' = Counter wird auf 0 zurückgesetzt
            --      '0' = Normalbetrieb
            --      Wird aktiv wenn Stop-Button gedrückt (Run='0')
            
            CE     => CE_H,
            -- CE (Count Enable): Steuert ob Counter zählt
            --                    '1' = Counter erhöht sich um 1
            --                    '0' = Counter bleibt unverändert
            --                    Kommt vom Prescaler (TC Signal)
            --                    Wird '1' alle 10 ms (100x pro Sekunde)
            
            CNTmax => "1001",        
            -- CNTmax: Maximum-Wert des Counters (binär "1001" = dezimal 9)
            --         Counter zählt: 0→1→2→3→4→5→6→7→8→9→0 (zyklisch)
            --         Wenn Counter = CNTmax und CE='1': TC wird '1', Counter→0
            
            Q      => Count_Hundertstel,
            -- Q: Aktueller Counter-Wert (4-Bit Ausgang)
            --    "0000" (0) bis "1001" (9)
            --    Wird an Decoder weitergegeben für Anzeige
            
            TC     => CE_Z           
            -- TC (Terminal Count): Wird '1' wenn Counter Maximum erreicht
            --                      Genau dann wenn: Q = CNTmax UND CE = '1'
            --                      Aktiviert den nächsten Counter (Zehntel)
            --                      Wird '1' wenn Hundertstel von 9→0 geht
        );
    -- VERHALTEN:
    --   - Bei jedem CE_H='1' (alle 10 ms): Counter++
    --   - Wenn Counter = 9 und CE_H='1': Counter→0, TC='1' für einen Takt
    --   - TC='1' aktiviert Zehntel-Counter (IC5)
    --   - Wenn res='1': Counter→0 sofort
    -- BEISPIEL (Schritt für Schritt):
    --   Zeit 00:00.00 → CE_H='1' → Counter: 0→1 → Anzeige: 00:00.01
    --   Zeit 00:00.01 → CE_H='1' → Counter: 1→2 → Anzeige: 00:00.02
    --   Zeit 00:00.02 → CE_H='1' → Counter: 2→3 → Anzeige: 00:00.03
    --   ...
    --   Zeit 00:00.08 → CE_H='1' → Counter: 8→9 → Anzeige: 00:00.09
    --   Zeit 00:00.09 → CE_H='1' → Counter: 9→0, TC='1' → Anzeige: 00:00.00
    --                    Gleichzeitig: CE_Z='1' → Zehntel-Counter wird aktiviert
    -- WARUM MODULO-10 (0-9) UND NICHT 0-99?
    --   0-9 = 10 Werte, passt zu 4-Bit BCD (0-9)
    --   0-99 würde 7-Bit benötigen (komplizierter)
    --   Kaskadierung: 10 Hundertstel = 1 Zehntel (einfacher!)
    -- WAS PASSIERT BEI ÜBERLAUF?
    --   Bei 9: CE_H='1' → Counter wird 0, TC='1' für 1 Takt
    --   TC='1' aktiviert nächsten Counter (Zehntel)
    --   Kein Datenverlust: Wert geht von 9→0, aber Zehntel wird erhöht
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC4: 7-SEGMENT-DECODER für Hundertstel
    -- ------------------------------------------------------------------------
    -- ZWECK: Wandelt 4-Bit BCD-Zahl in 7-Segment-Anzeige um
    --        Beispiel: "0101" (5) → "1101101" (Segmente für "5")
    IC4 : decoder_7_segment
        port map (
            EN => '1',
            -- EN (Enable): Aktiviert den Decoder
            --              '1' = Decoder arbeitet normal
            --              '0' = Alle Segmente aus (Ausgang = "0000000")
            --              Hier immer aktiv
            
            d  => Count_Hundertstel,
            -- d: 4-Bit Eingang (BCD-Zahl 0-9)
            --    Kommt vom Hundertstel-Counter
            --    "0000" bis "1001" (0 bis 9)
            
            y  => LED1
            -- y: 7-Bit Ausgang für LED-Anzeige
            --    Format: "gfedcba" (7 Segmente)
            --    Jedes Bit steuert ein Segment des 7-Segment-Displays
            --    '1' = Segment leuchtet, '0' = Segment aus
            --    Beispiel: "0111111" = 0, "0000110" = 1, "1011011" = 2, etc.
        );
    -- DECODER-TABELLE (vollständig mit visueller Darstellung):
    --   7-Segment-Layout:
    --        a
    --       ---
    --    f |   | b
    --       ---   <- g (Mitte)
    --    e |   | c
    --       ---
    --        d
    --
    --   Eingang "0000" (0) → Ausgang "0111111" (gfedcba) → Segmente: a,b,c,d,e,f
    --   Eingang "0001" (1) → Ausgang "0000110" (gfedcba) → Segmente: b,c
    --   Eingang "0010" (2) → Ausgang "1011011" (gfedcba) → Segmente: a,b,d,e,g
    --   Eingang "0011" (3) → Ausgang "1001111" (gfedcba) → Segmente: a,b,c,d,g
    --   Eingang "0100" (4) → Ausgang "1100110" (gfedcba) → Segmente: b,c,f,g
    --   Eingang "0101" (5) → Ausgang "1101101" (gfedcba) → Segmente: a,c,d,f,g
    --   Eingang "0110" (6) → Ausgang "1111101" (gfedcba) → Segmente: a,c,d,e,f,g
    --   Eingang "0111" (7) → Ausgang "0000111" (gfedcba) → Segmente: a,b,c
    --   Eingang "1000" (8) → Ausgang "1111111" (gfedcba) → Segmente: a,b,c,d,e,f,g
    --   Eingang "1001" (9) → Ausgang "1101111" (gfedcba) → Segmente: a,b,c,d,f,g
    -- WARUM 7-SEGMENT-DECODER?
    --   Counter gibt binäre Zahl (4-Bit) aus
    --   Mensch braucht lesbare Anzeige (Ziffern 0-9)
    --   Decoder wandelt binär → 7-Segment-Muster um
    --   Ohne Decoder: Würde nur binäre LEDs sehen (z.B. "1001" = 4 LEDs)
    --   Mit Decoder: Sieht lesbare Ziffer (z.B. "9")
    -- WIE FUNKTIONIERT DER DECODER INTERN?
    --   Decoder hat Lookup-Tabelle (case/when Statement)
    --   Jede Eingangskombination (0-9) → festes Ausgangsmuster
    --   Kombinatorische Logik (kein Takt nötig)
    --   Änderung am Eingang → sofortige Änderung am Ausgang
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC5: ZEHNTEL-COUNTER (Modulo-10 Counter)
    -- ------------------------------------------------------------------------
    -- ZWECK: Zählt Zehntel-Sekunden von 0 bis 9
    --        Wird 10x pro Sekunde aktualisiert
    IC5 : counter_modulo_N
        port map (
            clk    => clk,
            -- clk: Systemtakt (8 MHz)
            
            res    => res_combined,
            -- res: Reset (wie bei IC3)
            --      Wird aktiv wenn Stop-Button gedrückt
            
            CE     => CE_Z,
            -- CE: Count Enable vom Hundertstel-Counter (IC3)
            --     Wird '1' wenn Hundertstel von 9→0 geht
            --     Das passiert alle 100 ms (10x pro Sekunde)
            --     Warum? Hundertstel braucht 10 Schritte (0-9) für 1 Zehntel
            
            CNTmax => "1001",        
            -- CNTmax: Maximum = 9 (wie IC3)
            --         Counter zählt: 0→1→2→...→9→0
            
            Q      => Count_Zehntel,
            -- Q: Aktueller Wert (0-9)
            --    Wird an Decoder weitergegeben
            
            TC     => CE_S           
            -- TC: Terminal Count aktiviert Sekunden-Counter (IC7)
            --     Wird '1' wenn Zehntel von 9→0 geht
        );
    -- VERHALTEN:
    --   - Erhöht sich nur wenn Hundertstel von 9→0 geht
    --   - Zählt: 0→1→2→...→9→0 (zyklisch)
    --   - Bei 9→0: Aktiviert Sekunden-Counter
    -- BEISPIEL (Detailliert mit Timing):
    --   Zeit 00:00.09 → Hundertstel=9, Zehntel=0
    --   CE_H='1' → Hundertstel: 9→0, CE_Z='1' (für 1 Takt)
    --   CE_Z='1' → Zehntel: 0→1
    --   Ergebnis: 00:00.10 (Hundertstel=0, Zehntel=1)
    --
    --   Zeit 00:00.19 → Hundertstel=9, Zehntel=1
    --   CE_H='1' → Hundertstel: 9→0, CE_Z='1'
    --   CE_Z='1' → Zehntel: 1→2
    --   Ergebnis: 00:00.20 (Hundertstel=0, Zehntel=2)
    --
    --   Zeit 00:00.99 → Hundertstel=9, Zehntel=9
    --   CE_H='1' → Hundertstel: 9→0, CE_Z='1'
    --   CE_Z='1' → Zehntel: 9→0, CE_S='1' (für 1 Takt)
    --   CE_S='1' → Sekunden: 0→1
    --   Ergebnis: 00:01.00 (Hundertstel=0, Zehntel=0, Sekunden=1)
    -- WARUM KASKADIERUNG (Counter nacheinander)?
    --   Alternative: Ein großer Counter (0-5999) wäre komplizierter
    --   Kaskadierung: Einfacher zu verstehen und zu debuggen
    --   Jeder Counter hat klare Aufgabe (Hundertstel, Zehntel, etc.)
    --   Modular: Kann einzelne Counter testen
    -- TIMING-BEISPIEL (Was passiert in 1 Sekunde?):
    --   T=0.00s:  00:00.00 (alle Counter=0)
    --   T=0.01s:  00:00.01 (Hundertstel=1)
    --   T=0.10s:  00:00.10 (Hundertstel=0, Zehntel=1)
    --   T=0.20s:  00:00.20 (Hundertstel=0, Zehntel=2)
    --   T=1.00s:  00:01.00 (Hundertstel=0, Zehntel=0, Sekunden=1)
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC6: 7-SEGMENT-DECODER für Zehntel
    -- ------------------------------------------------------------------------
    IC6 : decoder_7_segment
        port map (
            EN => '1',
            -- Enable: immer aktiv
            
            d  => Count_Zehntel,
            -- Eingang: Zehntel-Wert (0-9)
            
            y  => LED2
            -- Ausgang: 7-Segment-Code für LED2
        );
    -- Funktioniert identisch wie IC4, nur für Zehntel
    -- INPUT: Count_Zehntel (0-9) vom Zehntel-Counter (IC5)
    -- OUTPUT: LED2 (7-Segment-Code für Zehntel-Anzeige)
    -- TIMING: Wird alle 100 ms aktualisiert (wenn Zehntel sich ändert)
    -- BEISPIEL: Count_Zehntel="0101" (5) → LED2 zeigt "5" auf Display
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC7: SEKUNDEN-COUNTER (Modulo-10 Counter)
    -- ------------------------------------------------------------------------
    -- ZWECK: Zählt Sekunden von 0 bis 9
    --        Wird 1x pro Sekunde aktualisiert
    IC7 : counter_modulo_N
        port map (
            clk    => clk,
            -- clk: Systemtakt (8 MHz)
            
            res    => res_combined,
            -- res: Reset (wie bei IC3, IC5)
            
            CE     => CE_S,
            -- CE: Count Enable vom Zehntel-Counter (IC5)
            --     Wird '1' wenn Zehntel von 9→0 geht
            --     Das passiert alle 1 Sekunde
            --     Warum? Zehntel braucht 10 Schritte (0-9) für 1 Sekunde
            
            CNTmax => "1001",        
            -- CNTmax: Maximum = 9
            --         Counter zählt: 0→1→2→...→9→0
            
            Q      => Count_Sekunden,
            -- Q: Aktueller Wert (0-9)
            
            TC     => CE_S10         
            -- TC: Terminal Count aktiviert Zehner-Counter (IC9)
            --     Wird '1' wenn Sekunden von 9→0 geht
        );
    -- VERHALTEN:
    --   - Erhöht sich nur wenn Zehntel von 9→0 geht
    --   - Zählt: 0→1→2→...→9→0 (zyklisch)
    --   - Bei 9→0: Aktiviert Zehner-Counter
    -- BEISPIEL:
    --   00:09.99 → Zehntel 9→0 → Sekunden 9→0 → Zehner 0→1 → 00:10.00
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC8: 7-SEGMENT-DECODER für Sekunden
    -- ------------------------------------------------------------------------
    IC8 : decoder_7_segment
        port map (
            EN => '1',
            d  => Count_Sekunden,
            y  => LED3
        );
    -- Funktioniert identisch wie IC4, nur für Sekunden
    -- INPUT: Count_Sekunden (0-9) vom Sekunden-Counter (IC7)
    -- OUTPUT: LED3 (7-Segment-Code für Sekunden-Anzeige)
    -- TIMING: Wird alle 1 Sekunde aktualisiert (wenn Sekunden sich ändert)
    -- BEISPIEL: Count_Sekunden="0011" (3) → LED3 zeigt "3" auf Display
    -- ZUSAMMEN MIT LED4: Zeigt Sekunden von 00-59
    --   LED4 zeigt Zehner (0-5), LED3 zeigt Einer (0-9)
    --   Beispiel: LED4="0101" (5), LED3="1001" (9) → Anzeige: "59" Sekunden
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC9: ZEHNER-COUNTER (Modulo-6 Counter)
    -- ------------------------------------------------------------------------
    -- ZWECK: Zählt Zehner-Sekunden von 0 bis 5
    --        Ermöglicht Anzeige von 0-59 Sekunden (5*10 + 9 = 59)
    --        Wird alle 10 Sekunden aktualisiert
    IC9 : counter_modulo_N
        port map (
            clk    => clk,
            -- clk: Systemtakt (8 MHz)
            
            res    => res_combined,
            -- res: Reset (wie bei anderen Counters)
            
            CE     => CE_S10,
            -- CE: Count Enable vom Sekunden-Counter (IC7)
            --     Wird '1' wenn Sekunden von 9→0 geht
            --     Das passiert alle 10 Sekunden
            
            CNTmax => "0101",        
            -- CNTmax: Maximum = 5 (binär "0101")
            --         Counter zählt: 0→1→2→3→4→5→0 (zyklisch)
            --         Warum nur bis 5? Damit max. 59 Sekunden möglich
            --         (5 Zehner * 10 + 9 Einer = 59 Sekunden)
            
            Q      => Count_Zehner,
            -- Q: Aktueller Wert (0-5)
            
            TC     => open           
            -- TC: Terminal Count wird NICHT verwendet (open)
            --     Warum? Es gibt keinen weiteren Counter danach
            --     Die Stoppuhr zeigt max. 59.99 Sekunden
        );
    -- VERHALTEN:
    --   - Erhöht sich nur wenn Sekunden von 9→0 geht
    --   - Zählt: 0→1→2→3→4→5→0 (zyklisch)
    --   - Bei 5→0: Startet wieder bei 0 (kein Überlauf, da max. 59 Sekunden)
    -- BEISPIEL (Detailliert):
    --   Zeit 00:09.99 → Sekunden=9, Zehner=0
    --   CE_S='1' → Sekunden: 9→0, CE_S10='1' (für 1 Takt)
    --   CE_S10='1' → Zehner: 0→1
    --   Ergebnis: 00:10.00 (Sekunden=0, Zehner=1)
    --
    --   Zeit 00:19.99 → Sekunden=9, Zehner=1
    --   CE_S='1' → Sekunden: 9→0, CE_S10='1'
    --   CE_S10='1' → Zehner: 1→2
    --   Ergebnis: 00:20.00 (Sekunden=0, Zehner=2)
    --
    --   Zeit 00:59.99 → Sekunden=9, Zehner=5
    --   CE_S='1' → Sekunden: 9→0, CE_S10='1'
    --   CE_S10='1' → Zehner: 5→0 (Überlauf!)
    --   Ergebnis: 00:00.00 (alle Counter=0, zurück auf Start)
    -- WARUM MAXIMUM = 5 (NICHT 6)?
    --   Zehner: 0-5 = 6 Werte (0,1,2,3,4,5)
    --   Sekunden: 0-9 = 10 Werte
    --   Max. Zeit: 5*10 + 9 = 59 Sekunden
    --   Warum nicht 6? Dann wäre max. 69 Sekunden, aber wir wollen 59 (wie echte Uhr)
    --   Mit Maximum=5: Zehner zeigt 0-5, Sekunden zeigt 0-9 → 00-59 Sekunden
    -- WAS PASSIERT BEI ÜBERLAUF (59.99 → 00.00)?
    --   Zehner: 5→0 (zurück auf Start)
    --   Sekunden: 9→0 (zurück auf Start)
    --   Zehntel: 9→0 (zurück auf Start)
    --   Hundertstel: 9→0 (zurück auf Start)
    --   Alle Counter werden synchron zurückgesetzt
    --   Stoppuhr startet von vorne (wie echte Stoppuhr)
    -- PRAKTISCHES BEISPIEL (Komplette Sekunde):
    --   T=0.00s:  00:00.00
    --   T=0.01s:  00:00.01
    --   T=0.10s:  00:00.10
    --   T=1.00s:  00:01.00
    --   T=10.00s: 00:10.00 (Zehner wird 1)
    --   T=20.00s: 00:20.00 (Zehner wird 2)
    --   T=59.99s: 00:59.99 (Maximum erreicht)
    --   T=60.00s: 00:00.00 (Überlauf, zurück auf Start)
    -- ------------------------------------------------------------------------
    
    -- ------------------------------------------------------------------------
    -- IC10: 7-SEGMENT-DECODER für Zehner
    -- ------------------------------------------------------------------------
    IC10 : decoder_7_segment
        port map (
            EN => '1',
            d  => Count_Zehner,
            y  => LED4
        );
    -- Funktioniert identisch wie IC4, nur für Zehner (0-5)
    -- INPUT: Count_Zehner (0-5) vom Zehner-Counter (IC9)
    -- OUTPUT: LED4 (7-Segment-Code für Zehner-Anzeige)
    -- TIMING: Wird alle 10 Sekunden aktualisiert (wenn Zehner sich ändert)
    -- BEISPIEL: Count_Zehner="0010" (2) → LED4 zeigt "2" auf Display
    -- BESONDERHEIT: Zeigt nur 0-5 (nicht 0-9 wie andere Counter)
    --   Warum? Max. 59 Sekunden → Zehner kann nur 0-5 sein
    --   Decoder funktioniert trotzdem für 0-5 (normale Decodierung)
    -- ZUSAMMEN MIT LED3: Zeigt Sekunden von 00-59
    --   LED4 zeigt Zehner (0-5), LED3 zeigt Einer (0-9)
    --   Beispiel: LED4="0101" (5), LED3="1001" (9) → Anzeige: "59" Sekunden
    -- ------------------------------------------------------------------------
    
end Structure;
-- ============================================================================

-- ============================================================================
-- ZUSAMMENFASSUNG DES SIGNALFLUSSES:
-- ============================================================================
-- 
-- 1. START-BUTTON → RS-FF → Run='1'
-- 2. Run='1' → Prescaler aktiv → teilt 8 MHz auf 100 Hz
-- 3. Prescaler gibt Impulse (CE_H) alle 10 ms
-- 4. CE_H → Hundertstel-Counter zählt 0-9 (100x pro Sekunde)
-- 5. Hundertstel bei 9→0 → CE_Z → Zehntel-Counter zählt 0-9 (10x pro Sekunde)
-- 6. Zehntel bei 9→0 → CE_S → Sekunden-Counter zählt 0-9 (1x pro Sekunde)
-- 7. Sekunden bei 9→0 → CE_S10 → Zehner-Counter zählt 0-5 (alle 10 Sekunden)
-- 8. Alle Counter-Werte → Decoder → LED-Anzeige
-- 9. STOP-BUTTON → RS-FF → Run='0' → Reset aller Counter → Anzeige 00:00.00
--
-- TIMING-ÜBERSICHT:
--   Prescaler:     100 Hz     (alle 10 ms)
--   Hundertstel:   100 Hz     (alle 10 ms)
--   Zehntel:       10 Hz      (alle 100 ms)
--   Sekunden:      1 Hz       (alle 1 s)
--   Zehner:        0.1 Hz     (alle 10 s)
--
-- MAXIMALE ANZEIGE: 59.99 Sekunden (00:59.99)
-- ============================================================================
--
-- PRAKTISCHE ANWENDUNGSBEISPIELE:
-- =================================
--
-- BEISPIEL 1: Stoppuhr starten und stoppen
--   Initial: 00:00.00 (alle Counter=0, Run='0')
--   Start gedrückt → Run='1' → Prescaler aktiv → Counter beginnen zu zählen
--   Zeit läuft: 00:00.01 → 00:00.02 → ... → 00:59.99
--   Stop gedrückt → Run='0' → Alle Counter auf 0 → Anzeige: 00:00.00
--
-- BEISPIEL 2: Zeit messen
--   Start bei T=0s → Stoppuhr läuft
--   Nach 12.34 Sekunden → Stop gedrückt
--   Anzeige zeigt: 00:12.34
--   (Zehner=1, Sekunden=2, Zehntel=3, Hundertstel=4)
--
-- BEISPIEL 3: Überlauf (nach 60 Sekunden)
--   Zeit 00:59.99 → nächster Takt
--   Zehner: 5→0, Sekunden: 9→0, Zehntel: 9→0, Hundertstel: 9→0
--   Anzeige: 00:00.00 (zurück auf Start)
--   Stoppuhr läuft weiter (wenn Run='1')
--
-- FEHLERBEISPIELE (Was passiert wenn...):
-- ========================================
--
-- FEHLER 1: Start und Stop gleichzeitig gedrückt
--   Start='1', Stop='1' → RS-FF: Run='0' (Reset dominant)
--   Ergebnis: Stoppuhr bleibt gestoppt (Sicherheit!)
--
-- FEHLER 2: Prescaler divider zu klein (z.B. 8000 statt 80000)
--   8 MHz ÷ 8000 = 1000 Hz (zu schnell!)
--   Hundertstel würde 1000x pro Sekunde zählen (statt 100x)
--   Ergebnis: Stoppuhr läuft 10x zu schnell!
--
-- FEHLER 3: CNTmax falsch (z.B. "1111" statt "1001")
--   Counter würde 0-15 zählen (statt 0-9)
--   Decoder würde Werte 10-15 nicht korrekt anzeigen
--   Ergebnis: Falsche Anzeige!
--
-- FEHLER 4: Reset-Logik falsch (z.B. res_combined <= Run statt not Run)
--   Run='1' → res_combined='1' → Counter werden resettet während sie laufen!
--   Ergebnis: Counter können nicht zählen (werden ständig resettet)
--
-- DESIGN-ENTSCHEIDUNGEN:
-- =======================
--
-- WARUM 4 COUNTER STATT EINEM GROSSEN?
--   Ein großer Counter (0-5999) wäre möglich, aber:
--   - Komplizierter zu verstehen
--   - Schwerer zu debuggen
--   - Weniger modular
--   - Kaskadierung ist klarer und einfacher
--
-- WARUM PRESCALER STATT ANDERER FREQUENZTEILUNG?
--   Prescaler ist einfach und flexibel
--   Kann divider ändern ohne Hardware zu ändern
--   Andere Methoden (PLL, etc.) sind komplexer
--
-- WARUM MODULO-N COUNTER STATT FESTEM COUNTER?
--   Flexibilität: Kann verschiedene Maxima setzen
--   Hundertstel: Max=9, Zehner: Max=5
--   Mit festem Counter müsste man verschiedene Counter-Typen haben
--
-- WARUM RS-FF STATT D-FF?
--   RS-FF hat zwei Eingänge (Set/Reset)
--   D-FF hätte nur einen Eingang (müsste Logik davor)
--   RS-FF ist direkter für Start/Stop-Funktion
--
-- ============================================================================

-- ============================================================================
-- SYNTAX ERKLÄRUNG (VHDL Syntax Explained)
-- ============================================================================
--
-- 1. LIBRARY UND USE STATEMENTS
--    ----------------------------
--    library IEEE;
--    - Deklariert eine Bibliothek (Sammlung von Paketen/Komponenten)
--    - IEEE ist die Standard-Bibliothek für VHDL
--
--    use IEEE.STD_LOGIC_1164.ALL;
--    - "use" macht Pakete/Inhalte einer Bibliothek verfügbar
--    - ".ALL" bedeutet: alles aus diesem Paket verwenden
--    - Ohne "use" müsste man schreiben: IEEE.STD_LOGIC_1164.std_logic
--
--    use work.FHWN_package.ALL;
--    - "work" ist das aktuelle Arbeitsverzeichnis/Projekt
--    - FHWN_package ist ein eigenes Paket mit Komponenten-Deklarationen
--
-- 2. ENTITY SYNTAX
--    --------------
--    entity Stop_Uhr is
--    - "entity" definiert die Schnittstelle (Interface) eines Moduls
--    - "Stop_Uhr" ist der Name der Entity
--    - Entity beschreibt NUR die Ein-/Ausgänge, NICHT die Funktionalität
--
--    port (
--        signal_name : direction type;
--    );
--    - "port" definiert die Ein-/Ausgänge
--    - "direction": in (Eingang), out (Ausgang), inout (bidirektional)
--    - "type": std_logic (1 Bit), std_logic_vector (mehrere Bits)
--    - Semikolon am Ende jedes Ports (außer dem letzten)
--
--    end Stop_Uhr;
--    - Beendet die Entity-Deklaration
--
-- 3. ARCHITECTURE SYNTAX
--    --------------------
--    architecture Structure of Stop_Uhr is
--    - "architecture" definiert die Implementierung einer Entity
--    - "Structure" ist der Name der Architecture (kann beliebig sein)
--    - "of Stop_Uhr" verknüpft diese Architecture mit der Entity
--    - Es kann mehrere Architectures für eine Entity geben
--
--    signal signal_name : type;
--    - "signal" deklariert interne Signale (Verbindungen zwischen Komponenten)
--    - Signale sind NICHT nach außen sichtbar
--    - Syntax: signal Name : Datentyp;
--
--    begin
--    - Beginnt den ausführbaren Teil der Architecture
--    - Alles zwischen "begin" und "end" wird ausgeführt
--
--    end Structure;
--    - Beendet die Architecture
--
-- 4. DATENTYPEN
--    -----------
--    std_logic
--    - 1-Bit Signal mit 9 möglichen Werten:
--      '0' = logisch 0, '1' = logisch 1, 'Z' = High-Impedance,
--      'U' = Undefined, 'X' = Unknown, 'H' = Weak High, 'L' = Weak Low,
--      'W' = Weak Unknown, '-' = Don't Care
--    - Wichtig für Simulation und Synthese
--
--    std_logic_vector(6 downto 0)
--    - Mehrbitiger Signal-Vektor
--    - "6 downto 0" bedeutet: Bit 6 (MSB) bis Bit 0 (LSB)
--    - Alternative: "0 to 6" (Bit 0 bis Bit 6, aber weniger gebräuchlich)
--    - Beispiel: LED1(6) ist das höchste Bit, LED1(0) das niedrigste
--
--    std_logic_vector(3 downto 0)
--    - 4-Bit Vektor (für Counter-Werte 0-9)
--    - Bits: 3, 2, 1, 0 (von links nach rechts)
--    - "1001" = Bit3=1, Bit2=0, Bit1=0, Bit0=1 = Dezimal 9
--
-- 5. ZUWEISUNGEN
--    ------------
--    signal_name <= value;
--    - "<=" ist die Signal-Zuweisung (Concurrent Assignment)
--    - Läuft parallel (gleichzeitig) mit anderen Zuweisungen
--    - Beispiel: res_combined <= not Run;
--    - "not" ist der logische NOT-Operator
--
--    WICHTIG: "<=" für Signale, ":=" für Variablen (in Prozessen)
--
-- 6. KOMPONENTEN-INSTANZIIERUNG
--    ---------------------------
--    Instanz_Name : Komponenten_Name
--        generic map (
--            parameter_name => value
--        )
--        port map (
--            port_name => signal_name,
--            port_name => signal_name
--        );
--
--    - "Instanz_Name": Eindeutiger Name für diese Instanz (z.B. IC1, IC2)
--    - "Komponenten_Name": Name der zu verwendenden Komponente (aus Package)
--    - "generic map": Übergabe von Parametern (z.B. divider => 80000)
--    - "port map": Verbindung von Ports mit Signalen
--    - "=>" verbindet Port-Namen (links) mit Signal-Namen (rechts)
--    - Beispiel: clk => clk (Port "clk" wird mit Signal "clk" verbunden)
--
-- 7. GENERIC MAP
--    ------------
--    generic map (divider => 80000)
--    - Übergibt Parameter an eine Komponente
--    - "divider" ist der Parameter-Name in der Komponente
--    - "80000" ist der übergebene Wert
--    - Ermöglicht Wiederverwendbarkeit (gleiche Komponente, verschiedene Werte)
--
-- 8. PORT MAP
--    ---------
--    port map (
--        clk => clk,
--        S   => Start,
--        Q   => Run
--    );
--    - Verbindet Ports der Komponente mit Signalen der Architecture
--    - Links (vor "=>"): Port-Name der Komponente
--    - Rechts (nach "=>"): Signal-Name in der Architecture
--    - Ports und Signale müssen kompatibel sein (gleicher Typ)
--
-- 9. BINÄRE LITERALE
--    ----------------
--    "1001"
--    - Binärer Literal (String in Anführungszeichen)
--    - "1001" = 4 Bits: 1, 0, 0, 1 = Dezimal 9
--    - Wird für std_logic_vector verwendet
--
--    "0101"
--    - "0101" = 4 Bits: 0, 1, 0, 1 = Dezimal 5
--
-- 10. OPERATOREN
--     -----------
--     not signal_name
--     - Logischer NOT-Operator
--     - Kehrt den Wert um: '0' → '1', '1' → '0'
--
--     signal1 and signal2
--     - Logischer AND-Operator
--     - Ergebnis '1' nur wenn beide '1' sind
--
--     signal1 or signal2
--     - Logischer OR-Operator
--     - Ergebnis '1' wenn mindestens einer '1' ist
--
-- 11. KOMMENTARE
--     -----------
--     -- Einzeiliger Kommentar
--     - Alles nach "--" bis Zeilenende ist Kommentar
--     - Wird vom Compiler ignoriert
--
--     /* Mehrzeiliger Kommentar (nicht in VHDL!) */
--     - VHDL unterstützt KEINE mehrzeiligen Kommentare
--     - Jede Zeile muss "--" haben
--
-- 12. CASE-SENSITIVITÄT
--     ------------------
--     - VHDL ist NICHT case-sensitive
--     - "CLK", "clk", "Clk" sind identisch
--     - Aber: Konvention ist lowercase für Signale
--
-- 13. SEMIKOLONS
--     -----------
--     - Semikolon am Ende von:
--       * Port-Deklarationen (außer letzter)
--       * Signal-Deklarationen
--       * Zuweisungen
--       * Port-Map Einträgen (außer letzter)
--     - KEIN Semikolon nach:
--       * "begin", "end", "if", "then", "else"
--
-- 14. RESERVED WORDS (Schlüsselwörter)
--     ---------------------------------
--     - library, use, entity, port, architecture, signal, begin, end,
--       component, generic, map, is, of, in, out, inout, downto, to,
--       std_logic, std_logic_vector, all, work
--     - Können NICHT als Signal-/Port-Namen verwendet werden
--
-- 15. NAMENSKONVENTIONEN
--     -------------------
--     - Namen beginnen mit Buchstabe
--     - Können Buchstaben, Zahlen, Underscore enthalten
--     - Keine Leerzeichen
--     - Beispiele: clk, Start, LED1, Count_Hundertstel
--
-- ============================================================================

-- ============================================================================
-- CODE STRUKTUR (Code Structure)
-- ============================================================================
--
-- HIERARCHISCHE STRUKTUR:
-- -----------------------
--
-- Stop_Uhr.vhd
-- │
-- ├─── LIBRARY DECLARATIONS (Zeilen 8-24)
-- │    ├─── library IEEE;
-- │    ├─── use IEEE.STD_LOGIC_1164.ALL;
-- │    └─── use work.FHWN_package.ALL;
-- │
-- ├─── ENTITY DECLARATION (Zeilen 26-68)
-- │    ├─── entity Stop_Uhr is
-- │    └─── port (
-- │         ├─── Inputs: clk, Start, Stop
-- │         └─── Outputs: LED1, LED2, LED3, LED4
-- │
-- └─── ARCHITECTURE (Zeilen 71-502)
--      │
--      ├─── SIGNAL DECLARATIONS (Zeilen 75-147)
--      │    ├─── Steuerungssignale: Run, CE_H, CE_Z, CE_S, CE_S10
--      │    ├─── Counter-Ausgänge: Count_Hundertstel, Count_Zehntel,
--      │    │                      Count_Sekunden, Count_Zehner
--      │    └─── Reset-Signal: res_combined
--      │
--      ├─── BEGIN (Zeile 149)
--      │    │
--      │    ├─── CONCURRENT ASSIGNMENTS (Zeilen 151-162)
--      │    │    └─── res_combined <= not Run;
--      │    │
--      │    └─── COMPONENT INSTANTIATIONS (Zeilen 165-500)
--      │         │
--      │         ├─── IC1: RS_FF (Zeilen 170-203)
--      │         │    └─── Start/Stop Kontrolle
--      │         │
--      │         ├─── IC2: pre_scaler (Zeilen 206-252)
--      │         │    └─── Frequenzteilung 8 MHz → 100 Hz
--      │         │
--      │         ├─── IC3: counter_modulo_N (Zeilen 255-302)
--      │         │    └─── Hundertstel-Counter (0-9)
--      │         │
--      │         ├─── IC4: decoder_7_segment (Zeilen 305-334)
--      │         │    └─── Decoder für Hundertstel → LED1
--      │         │
--      │         ├─── IC5: counter_modulo_N (Zeilen 337-377)
--      │         │    └─── Zehntel-Counter (0-9)
--      │         │
--      │         ├─── IC6: decoder_7_segment (Zeilen 380-394)
--      │         │    └─── Decoder für Zehntel → LED2
--      │         │
--      │         ├─── IC7: counter_modulo_N (Zeilen 397-432)
--      │         │    └─── Sekunden-Counter (0-9)
--      │         │
--      │         ├─── IC8: decoder_7_segment (Zeilen 435-444)
--      │         │    └─── Decoder für Sekunden → LED3
--      │         │
--      │         ├─── IC9: counter_modulo_N (Zeilen 447-488)
--      │         │    └─── Zehner-Counter (0-5)
--      │         │
--      │         └─── IC10: decoder_7_segment (Zeilen 491-500)
--      │              └─── Decoder für Zehner → LED4
--      │
--      └─── END Structure (Zeile 502)
--
-- SIGNALFLUSS-STRUKTUR:
-- ---------------------
--
-- [EINGÄNGE]
--    │
--    ├─── clk ──────────────┐
--    ├─── Start ────┐       │
--    └─── Stop ─────┼───┐   │
--                   │   │   │
--              [IC1: RS_FF] │
--                   │   │   │
--                   └───┼───┼─── Run ────┐
--                       │   │           │
--                       │   └─── res_combined ────┐
--                       │                         │
--                  [IC2: Prescaler]               │
--                       │                         │
--                       └─── CE_H ────┐            │
--                                     │            │
--                            [IC3: Hundertstel]    │
--                                     │            │
--                            ┌────────┴────────┐   │
--                            │                 │   │
--                    Count_Hundertstel      CE_Z    │
--                            │                 │   │
--                    [IC4: Decoder]    [IC5: Zehntel] │
--                            │                 │   │
--                          LED1         ┌──────┴───┐ │
--                                       │          │ │
--                              Count_Zehntel    CE_S │
--                                       │          │ │
--                              [IC6: Decoder] [IC7: Sekunden] │
--                                       │          │ │
--                                     LED2    ┌────┴───┐ │
--                                             │        │ │
--                                    Count_Sekunden  CE_S10 │
--                                             │        │ │
--                                    [IC8: Decoder] [IC9: Zehner] │
--                                             │        │ │
--                                           LED3    Count_Zehner │
--                                                      │        │
--                                              [IC10: Decoder]  │
--                                                      │        │
--                                                    LED4       │
--                                                               │
-- [AUSGÄNGE] ←──────────────────────────────────────────────────┘
--
-- KOMPONENTEN-HIERARCHIE:
-- -----------------------
--
-- Stop_Uhr (Top-Level)
-- │
-- ├─── RS_FF (IC1)
-- │    └─── Speichert Start/Stop Zustand
-- │
-- ├─── pre_scaler (IC2)
-- │    └─── Teilt Frequenz: 8 MHz → 100 Hz
-- │
-- ├─── counter_modulo_N (IC3, IC5, IC7, IC9)
-- │    ├─── IC3: Hundertstel (0-9)
-- │    ├─── IC5: Zehntel (0-9)
-- │    ├─── IC7: Sekunden (0-9)
-- │    └─── IC9: Zehner (0-5)
-- │
-- └─── decoder_7_segment (IC4, IC6, IC8, IC10)
--      ├─── IC4: Hundertstel → LED1
--      ├─── IC6: Zehntel → LED2
--      ├─── IC8: Sekunden → LED3
--      └─── IC10: Zehner → LED4
--
-- TIMING-HIERARCHIE:
-- ------------------
--
-- Systemtakt (8 MHz, 125 ns)
--     │
--     └─── Prescaler (÷80000)
--          │
--          └─── 100 Hz (10 ms) → Hundertstel-Counter
--               │
--               └─── 10 Hz (100 ms) → Zehntel-Counter
--                    │
--                    └─── 1 Hz (1 s) → Sekunden-Counter
--                         │
--                         └─── 0.1 Hz (10 s) → Zehner-Counter
--
-- ABHÄNGIGKEITEN:
-- ---------------
--
-- IC1 (RS_FF) → Run Signal
--     │
--     ├─── IC2 (Prescaler) benötigt Run
--     │    │
--     │    └─── IC3 (Hundertstel) benötigt CE_H
--     │         │
--     │         ├─── IC4 (Decoder) benötigt Count_Hundertstel
--     │         │
--     │         └─── IC5 (Zehntel) benötigt CE_Z
--     │              │
--     │              ├─── IC6 (Decoder) benötigt Count_Zehntel
--     │              │
--     │              └─── IC7 (Sekunden) benötigt CE_S
--     │                   │
--     │                   ├─── IC8 (Decoder) benötigt Count_Sekunden
--     │                   │
--     │                   └─── IC9 (Zehner) benötigt CE_S10
--     │                        │
--     │                        └─── IC10 (Decoder) benötigt Count_Zehner
--     │
--     └─── res_combined benötigt Run (für Reset aller Counter)
--
-- PARALLELITÄT:
-- -------------
-- Alle Komponenten arbeiten PARALLEL (gleichzeitig):
-- - IC1-IC10 werden alle gleichzeitig ausgeführt
-- - Signale werden parallel übertragen
-- - Decoder arbeiten parallel (LED1-LED4 werden gleichzeitig aktualisiert)
--
-- SEQUENZIELLE ABHÄNGIGKEITEN:
-- -----------------------------
-- Trotz Parallelität gibt es logische Abhängigkeiten:
-- 1. IC1 muss zuerst Run='1' setzen
-- 2. IC2 kann dann Impulse geben
-- 3. IC3 kann dann zählen
-- 4. IC3 muss Maximum erreichen, bevor IC5 zählen kann
-- 5. IC5 muss Maximum erreichen, bevor IC7 zählen kann
-- 6. IC7 muss Maximum erreichen, bevor IC9 zählen kann
--
-- ============================================================================
-- VISUELLES TIMING-DIAGRAMM (Erste 2 Sekunden):
-- ============================================================================
--
-- Zeit    | Prescaler | Hundertstel | Zehntel | Sekunden | Zehner | Anzeige
-- --------|-----------|-------------|---------|----------|--------|----------
-- 0.00s   | TC='0'    | 0           | 0       | 0        | 0      | 00:00.00
-- 0.01s   | TC='1'    | 0→1         | 0       | 0        | 0      | 00:00.01
-- 0.02s   | TC='1'    | 1→2         | 0       | 0        | 0      | 00:00.02
-- 0.09s   | TC='1'    | 8→9         | 0       | 0        | 0      | 00:00.09
-- 0.10s   | TC='1'    | 9→0,CE_Z='1'| 0→1     | 0        | 0      | 00:00.10
-- 0.11s   | TC='1'    | 0→1         | 1       | 0        | 0      | 00:00.11
-- 0.20s   | TC='1'    | 9→0,CE_Z='1'| 1→2     | 0        | 0      | 00:00.20
-- 0.99s   | TC='1'    | 8→9         | 9       | 0        | 0      | 00:00.99
-- 1.00s   | TC='1'    | 9→0,CE_Z='1'| 9→0,CE_S='1'| 0→1  | 0      | 00:01.00
-- 1.01s   | TC='1'    | 0→1         | 0       | 1        | 0      | 00:01.01
-- 1.10s   | TC='1'    | 9→0,CE_Z='1'| 0→1     | 1        | 0      | 00:01.10
-- 2.00s   | TC='1'    | 9→0,CE_Z='1'| 9→0,CE_S='1'| 1→2  | 0      | 00:02.00
-- 10.00s  | TC='1'    | 9→0,CE_Z='1'| 9→0,CE_S='1'| 9→0,CE_S10='1'| 0→1 | 00:10.00
--
-- LEGENDE:
--   TC='1' = Prescaler gibt Impuls (alle 10 ms)
--   CE_Z='1' = Hundertstel hat Maximum erreicht (alle 100 ms)
--   CE_S='1' = Zehntel hat Maximum erreicht (alle 1 s)
--   CE_S10='1' = Sekunden hat Maximum erreicht (alle 10 s)
--
-- ============================================================================
-- KOMPLETTES BEISPIEL: Stoppuhr von Start bis Stop
-- ============================================================================
--
-- SCHRITT 1: Initialisierung
--   Alle Signale: Run='0', res_combined='1', alle Counter=0
--   Anzeige: 00:00.00
--   Prescaler: zählt nicht (CE=Run='0')
--
-- SCHRITT 2: Start-Button wird gedrückt (bei T=0s)
--   Start='1' für 1 Takt → RS-FF: Run='1'
--   res_combined='0' (Reset inaktiv)
--   Prescaler beginnt zu zählen (CE=Run='1')
--   Counter bleiben bei 0 (noch kein Impuls)
--
-- SCHRITT 3: Erste 100 ms (0.00s - 0.10s)
--   T=0.01s: Prescaler gibt ersten Impuls → Hundertstel: 0→1 → Anzeige: 00:00.01
--   T=0.02s: Prescaler gibt Impuls → Hundertstel: 1→2 → Anzeige: 00:00.02
--   ...
--   T=0.10s: Prescaler gibt Impuls → Hundertstel: 9→0, CE_Z='1' → Zehntel: 0→1
--           → Anzeige: 00:00.10
--
-- SCHRITT 4: Erste Sekunde (0.00s - 1.00s)
--   Hundertstel zählt: 0→1→2→...→9→0 (10x)
--   Zehntel zählt: 0→1 (bei 0.10s)
--   T=1.00s: Zehntel: 9→0, CE_S='1' → Sekunden: 0→1 → Anzeige: 00:01.00
--
-- SCHRITT 5: Nach 12.34 Sekunden
--   Zehner=1, Sekunden=2, Zehntel=3, Hundertstel=4
--   Anzeige: 00:12.34
--
-- SCHRITT 6: Stop-Button wird gedrückt
--   Stop='1' für 1 Takt → RS-FF: Run='0'
--   res_combined='1' (Reset aktiv)
--   Alle Counter werden sofort auf 0 gesetzt
--   Prescaler stoppt (CE=Run='0')
--   Anzeige: 00:00.00
--
-- ============================================================================
-- HÄUFIGE FRAGEN (FAQ):
-- ============================================================================
--
-- FRAGE 1: Warum wird Prescaler nicht resettet?
--   ANTWORT: Prescaler soll kontinuierlich laufen
--            Reset würde Prescaler auf 0 setzen → Timing würde sich verschieben
--            Nur Counter werden resettet (für saubere Anzeige)
--
-- FRAGE 2: Was passiert wenn Start während Counter läuft gedrückt wird?
--   ANTWORT: Nichts! Run ist bereits '1'
--            RS-FF speichert Zustand → Start='1' ändert nichts wenn Run='1'
--            Counter laufen weiter normal
--
-- FRAGE 3: Kann die Stoppuhr über 59.99 Sekunden hinaus zählen?
--   ANTWORT: Nein! Bei 59.99 → nächster Takt → 00:00.00 (Überlauf)
--            Zehner-Counter hat Maximum=5, kann nicht höher
--            Für längere Zeiten müsste man Maximum erhöhen oder weiteren Counter hinzufügen
--
-- FRAGE 4: Warum 4 separate Counter statt einem großen?
--   ANTWORT: Modularität: Jeder Counter hat klare Aufgabe
--            Einfacher zu verstehen und zu debuggen
--            Kann einzelne Counter testen
--            Kaskadierung ist Standard-Pattern für digitale Uhren
--
-- FRAGE 5: Wie genau ist die Stoppuhr?
--   ANTWORT: Theoretisch: ±10 ms (1 Hundertstel Sekunde)
--            Praktisch: Abhängig von Systemtakt-Genauigkeit
--            Prescaler-Teiler: 80000 (exakt)
--            Timing: 8 MHz ÷ 80000 = 100 Hz (exakt)
--
-- FRAGE 6: Was passiert bei sehr schnellem Start-Stop-Wechsel?
--   ANTWORT: RS-FF reagiert auf Taktflanke
--            Wenn Start und Stop im selben Takt: Reset dominant → Run='0'
--            Stoppuhr bleibt gestoppt (Sicherheit!)
--
-- ============================================================================
-- TEST-SZENARIEN (Für Simulation/Testbench):
-- ============================================================================
--
-- TEST 1: Normaler Betrieb
--   1. Start='1' für 1 Takt → Run='1'
--   2. Warte 1 Sekunde → Anzeige sollte 00:01.00 zeigen
--   3. Stop='1' für 1 Takt → Run='0', Anzeige sollte 00:00.00 zeigen
--
-- TEST 2: Schneller Start-Stop
--   1. Start='1' für 1 Takt → Run='1'
--   2. Warte 0.05 Sekunden → Anzeige sollte 00:00.05 zeigen
--   3. Stop='1' für 1 Takt → Run='0', Anzeige sollte 00:00.00 zeigen
--
-- TEST 3: Überlauf-Test
--   1. Start='1' für 1 Takt → Run='1'
--   2. Warte 60 Sekunden → Anzeige sollte 00:00.00 zeigen (Überlauf)
--
-- TEST 4: Reset während Betrieb
--   1. Start='1' → Run='1', Counter zählen
--   2. Nach 5 Sekunden: Stop='1' → Run='0', res_combined='1'
--   3. Alle Counter sollten sofort auf 0 sein
--
-- ============================================================================