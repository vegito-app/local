Feature: Firebase emulators on the Vegito Debian image
  Scenario: Run the Payment dependencies without cloud credentials
    Given the local Firebase image built for the target architecture
    When the firebase user runs the emulator smoke test with a demo project
    Then Java and javac report major version 25
    And localproxy remains executable
    And Firestore accepts connections on port 8090
    And Pub/Sub accepts connections on port 8085
    And the Firebase CLI exits successfully after shutting both emulators down
