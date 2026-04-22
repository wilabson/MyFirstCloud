//
//  FirebaseManager.swift
//  MyFirstCloud
//

import FirebaseFirestore

/// Hanterar alla anrop mot Firestore. Fyll i enligt README (async/await).
final class FirebaseManager {

    var errorMessage: String?
    
    // TODO: Lägg till en `private let db`-property som pekar på Firestore.
    // Rekommendation: `private let db = Firestore.firestore()` — se README ("Var ska db ligga?").
    private let db = Firestore.firestore()

    /// Hämtar alla dokument i kollektionen `notes` och gör om dem till `CloudNote`.
    func fetchNotes() async -> [CloudNote] {
        // TODO: Hämta dokument asynkront från kollektionen "notes" (try await + getDocuments).
        // TODO: Bygg en [CloudNote] från resultatet (t.ex. data(as: CloudNote.self) per dokument).
        do {
            let snapshot = try await db.collection("notes").getDocuments()
            let notes = snapshot.documents.compactMap { doc -> CloudNote? in
                let data = doc.data()
                guard let text = data["text"] as? String else { return nil }
                return CloudNote(id: doc.documentID, text: text)
            }
            return notes
        } catch {
            self.errorMessage = "Kunde inte hämta: \(error.localizedDescription)"
            return []
        }
    }

    /// Sparar en ny anteckning som ett nytt dokument i kollektionen `notes`.
    func saveNote(text: String) async {
        // TODO: Lägg till ett nytt dokument asynkront med addDocument — data: ["text": text].
        // Använd samma `db`-property som i fetchNotes (ingen ny `let db` i varje funktion).
        do {
            try await db.collection("notes").addDocument(data: ["text": text])
        } catch {
            self.errorMessage = "Kunde inte spara: \(error.localizedDescription)"
        }
    }
}
