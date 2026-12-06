
import SwiftUI

struct ContentView: View {
    @State private var projects = [
        "Mon premier projet",
        "ROBY ZERO",
        "Dolphy"
    ]

    @State private var showNewProject = false
    @State private var projectName = ""

    private let green = Color(red: 0.1, green: 0.95, blue: 0.45)

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("ROBZTECH")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(green)

                                Text("X")
                                    .font(.system(size: 42, weight: .black))
                                    .foregroundStyle(.white)
                            }

                            Spacer()

                            Image(systemName: "chevron.left.forwardslash.chevron.right")
                                .font(.system(size: 30))
                                .foregroundStyle(green)
                        }

                        Text("TON STUDIO DE DÉVELOPPEMENT")
                            .font(.caption.bold())
                            .foregroundStyle(.gray)

                        Button {
                            showNewProject = true
                        } label: {
                            Label("NOUVEAU PROJET", systemImage: "plus")
                                .font(.headline.bold())
                                .foregroundStyle(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(green)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        Text("MES PROJETS")
                            .font(.headline.bold())
                            .foregroundStyle(.white)

                        ForEach(projects, id: \.self) { project in
                            NavigationLink {
                                ProjectEditor(name: project)
                            } label: {
                                HStack {
                                    Image(systemName: "app")
                                        .foregroundStyle(green)
                                        .font(.title2)

                                    Text(project)
                                        .foregroundStyle(.white)
                                        .fontWeight(.semibold)

                                    Spacer()

                                    Image(systemName: "chevron.right")
                                        .foregroundStyle(.gray)
                                }
                                .padding()
                                .background(Color.white.opacity(0.08))
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("ROBZTECH X")
                                .foregroundStyle(green)
                                .font(.headline)

                            Text("Version 1.0 • SwiftUI")
                                .foregroundStyle(.gray)
                                .font(.caption)
                        }
                    }
                    .padding()
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .alert("Nouveau projet", isPresented: $showNewProject) {
                TextField("Nom du projet", text: $projectName)
                Button("Créer") {
                    let name = projectName.trimmingCharacters(in: .whitespaces)
                    if !name.isEmpty {
                        projects.append(name)
                        projectName = ""
                    }
                }
                Button("Annuler", role: .cancel) {
                    projectName = ""
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct ProjectEditor: View {
    let name: String
    @State private var code = "// Bienvenue dans ROBZTECH X\n\nimport SwiftUI\n\nstruct MyApp: View {\n    var body: some View {\n        Text(\"Hello ROBZTECH\")\n    }\n}"

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 15) {
                Text(name.uppercased())
                    .font(.title2.bold())
                    .foregroundStyle(.green)

                Text("ÉDITEUR SWIFT")
                    .font(.caption.bold())
                    .foregroundStyle(.gray)

                TextEditor(text: $code)
                    .font(.system(.body, design: .monospaced))
                    .scrollContentBackground(.hidden)
                    .foregroundStyle(.green)
                    .padding(8)
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Text("Éditeur de texte : le code n'est pas compilé dans l'application.")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
            .padding()
        }
        .preferredColorScheme(.dark)
    }
}
