
import SwiftUI

struct RobyProject: Identifiable {
    let id = UUID()
    var name: String
    var icon: String
    var code: String
}

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var projects: [RobyProject] = [
        RobyProject(
            name: "Mon application",
            icon: "app.fill",
            code: """
            import SwiftUI

            struct ContentView: View {
                var body: some View {
                    Text("Hello ROBZTECH!")
                }
            }
            """
        )
    ]

    @State private var selectedProject: UUID?
    @State private var newName = ""
    @State private var showingNewProject = false
    @State private var darkMode = true
    @State private var accentGreen = true

    private var backgroundColor: Color {
        darkMode ? Color(red: 0.035, green: 0.045, blue: 0.05) : Color(.systemGroupedBackground)
    }

    private var foregroundColor: Color {
        darkMode ? .white : .primary
    }

    private var accent: Color {
        accentGreen ? .green : .cyan
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            home
                .tabItem {
                    Label("Accueil", systemImage: "house.fill")
                }
                .tag(0)

            editor
                .tabItem {
                    Label("RobzCode", systemImage: "chevron.left.forwardslash.chevron.right")
                }
                .tag(1)

            terminal
                .tabItem {
                    Label("Terminal", systemImage: "terminal.fill")
                }
                .tag(2)

            store
                .tabItem {
                    Label("RobzStore", systemImage: "square.grid.2x2.fill")
                }
                .tag(3)

            settings
                .tabItem {
                    Label("Réglages", systemImage: "gearshape.fill")
                }
                .tag(4)
        }
        .tint(accent)
        .preferredColorScheme(darkMode ? .dark : .light)
        .alert("Nouveau projet", isPresented: $showingNewProject) {
            TextField("Nom du projet", text: $newName)
            Button("Créer") {
                let name = newName.trimmingCharacters(in: .whitespaces)
                guard !name.isEmpty else { return }
                let project = RobyProject(
                    name: name,
                    icon: "app.fill",
                    code: "import SwiftUI\n\nstruct ContentView: View {\n    var body: some View {\n        Text(\"Hello ROBZTECH!\")\n    }\n}"
                )
                projects.append(project)
                selectedProject = project.id
                newName = ""
                selectedTab = 1
            }
            Button("Annuler", role: .cancel) {
                newName = ""
            }
        } message: {
            Text("Donne un nom à ton application.")
        }
    }

    // MARK: - ACCUEIL

    private var home: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    VStack(alignment: .leading, spacing: 7) {
                        Text("ROBZTECH")
                            .font(.system(size: 15, weight: .bold))
                            .tracking(4)
                            .foregroundStyle(accent)

                        Text("X ULTIMATE")
                            .font(.system(size: 34, weight: .black))

                        Text("Ton studio de développement iOS.")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 20)

                    HStack(spacing: 12) {
                        Image(systemName: "bolt.fill")
                            .font(.largeTitle)
                            .foregroundStyle(accent)

                        VStack(alignment: .leading) {
                            Text("STUDIO READY")
                                .font(.headline)
                            Text("Version 2.0 • ROBZTECH")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Circle()
                            .fill(.green)
                            .frame(width: 10, height: 10)
                    }
                    .padding()
                    .background(.green.opacity(0.10))
                    .clipShape(RoundedRectangle(cornerRadius: 18))

                    Text("OUTILS")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)

                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 12) {
                        toolCard("RobzCode", icon: "chevron.left.forwardslash.chevron.right", color: .green, tab: 1)
                        toolCard("Terminal", icon: "terminal.fill", color: .cyan, tab: 2)
                        toolCard("RobzStore", icon: "square.grid.2x2.fill", color: .orange, tab: 3)
                        toolCard("Réglages", icon: "gearshape.fill", color: .purple, tab: 4)
                    }

                    HStack {
                        Text("MES PROJETS")
                            .font(.caption.bold())
                            .foregroundStyle(.secondary)
                        Spacer()
                        Button {
                            showingNewProject = true
                        } label: {
                            Label("Ajouter", systemImage: "plus")
                                .font(.caption.bold())
                        }
                    }

                    ForEach(projects) { project in
                        Button {
                            selectedProject = project.id
                            selectedTab = 1
                        } label: {
                            HStack {
                                Image(systemName: project.icon)
                                    .font(.title2)
                                    .foregroundStyle(accent)
                                    .frame(width: 45, height: 45)
                                    .background(accent.opacity(0.12))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))

                                VStack(alignment: .leading) {
                                    Text(project.name)
                                        .font(.headline)
                                        .foregroundStyle(foregroundColor)
                                    Text("Projet SwiftUI")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.secondary)
                            }
                            .padding()
                            .background(.secondary.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                    }
                }
                .padding()
            }
            .background(backgroundColor)
            .foregroundStyle(foregroundColor)
            .navigationBarHidden(true)
        }
    }

    private func toolCard(_ title: String, icon: String, color: Color, tab: Int) -> some View {
        Button {
            selectedTab = tab
        } label: {
            VStack(alignment: .leading, spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 27))
                    .foregroundStyle(color)

                Text(title)
                    .font(.headline)
                    .foregroundStyle(foregroundColor)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.secondary.opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 18))
        }
    }

    // MARK: - ROBZCODE

    private var editor: some View {
        NavigationStack {
            VStack(spacing: 12) {
                if let index = projects.firstIndex(where: { $0.id == selectedProject }) {
                    HStack {
                        Image(systemName: "doc.text")
                        Text(projects[index].name)
                            .font(.headline)
                        Spacer()
                        Text("SWIFT")
                            .font(.caption.bold())
                            .foregroundStyle(accent)
                    }
                    .padding(.horizontal)

                    TextEditor(text: $projects[index].code)
                        .font(.system(size: 14, design: .monospaced))
                        .scrollContentBackground(.hidden)
                        .padding(8)
                        .background(.secondary.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .padding(.horizontal)

                    HStack {
                        Label("Éditeur Swift", systemImage: "chevron.left.forwardslash.chevron.right")
                        Spacer()
                        Text("Sauvegarde en mémoire")
                            .foregroundStyle(.secondary)
                    }
                    .font(.caption)
                    .padding()
                } else {
                    ContentUnavailableView(
                        "Aucun projet sélectionné",
                        systemImage: "doc.text",
                        description: Text("Choisis un projet depuis l'accueil.")
                    )
                }
            }
            .background(backgroundColor)
            .navigationTitle("ROB ZCODE")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingNewProject = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }

    // MARK: - TERMINAL

    private var terminal: some View {
        NavigationStack {
            TerminalView(accent: accent)
                .background(backgroundColor)
                .navigationTitle("Terminal")
        }
    }

    // MARK: - STORE

    private var store: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("ROB ZSTORE")
                        .font(.largeTitle.bold())

                    Text("Des modèles pour commencer tes projets.")
                        .foregroundStyle(.secondary)

                    storeCard(
                        "Application SwiftUI",
                        description: "Un écran de départ simple.",
                        icon: "iphone",
                        code: "import SwiftUI\n\nstruct ContentView: View {\n    var body: some View {\n        Text(\"Ma première app!\")\n    }\n}"
                    )

                    storeCard(
                        "Compteur",
                        description: "Un compteur interactif.",
                        icon: "plusminus",
                        code: "import SwiftUI\n\nstruct ContentView: View {\n    @State private var count = 0\n    var body: some View {\n        VStack {\n            Text(\"\\(count)\")\n            Button(\"Ajouter\") { count += 1 }\n        }\n    }\n}"
                    )

                    storeCard(
                        "Écran de bienvenue",
                        description: "Une page d'accueil personnalisable.",
                        icon: "sparkles",
                        code: "import SwiftUI\n\nstruct ContentView: View {\n    var body: some View {\n        VStack {\n            Image(systemName: \"star.fill\")\n            Text(\"Bienvenue!\")\n        }\n    }\n}"
                    )
                }
                .padding()
            }
            .background(backgroundColor)
            .foregroundStyle(foregroundColor)
        }
    }

    private func storeCard(
        _ title: String,
        description: String,
        icon: String,
        code: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.largeTitle)
                .foregroundStyle(accent)

            Text(title)
                .font(.headline)

            Text(description)
                .font(.caption)
                .foregroundStyle(.secondary)

            Button {
                let project = RobyProject(
                    name: title,
                    icon: icon,
                    code: code
                )
                projects.append(project)
                selectedProject = project.id
                selectedTab = 1
            } label: {
                Label("Ajouter à mes projets", systemImage: "plus.circle.fill")
                    .font(.subheadline.bold())
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.secondary.opacity(0.09))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    // MARK: - SETTINGS

    private var settings: some View {
        NavigationStack {
            Form {
                Section("Apparence") {
                    Toggle("Mode sombre", isOn: $darkMode)
                    Toggle("Accent vert", isOn: $accentGreen)
                }

                Section("ROBZTECH") {
                    LabeledContent("Application", value: "ROBZTECH X")
                    LabeledContent("Version", value: "2.0 Ultimate")
                    LabeledContent("Développeur", value: "RobzTech")
                }

                Section("Informations") {
                    Label("Éditeur Swift", systemImage: "chevron.left.forwardslash.chevron.right")
                    Label("Terminal de démonstration", systemImage: "terminal")
                    Label("Modèles de projets", systemImage: "square.grid.2x2")
                }
            }
            .scrollContentBackground(.hidden)
            .background(backgroundColor)
            .navigationTitle("Réglages")
        }
    }
}

// MARK: - TERMINAL VIEW

struct TerminalView: View {
    let accent: Color

    @State private var command = ""
    @State private var output = """
    ROBZTECH TERMINAL [Version 2.0]
    Bienvenue dans ROBZTECH X.
    Tape help pour afficher les commandes.
    """

    private func runCommand() {
        let input = command.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !input.isEmpty else { return }

        output += "\n\nrobztech@iphone:~$ \(input)"

        switch input.lowercased() {
        case "help":
            output += "\nCommandes disponibles :\nhelp\nclear\nabout\nversion\nprojects"
        case "about":
            output += "\nROBZTECH X est ton studio SwiftUI."
        case "version":
            output += "\nROBZTECH X version 2.0"
        case "projects":
            output += "\nConsulte tes projets dans l'onglet Accueil."
        case "clear":
            output = "Terminal effacé.\nrobztech@iphone:~$"
        default:
            output += "\nCommande inconnue. Tape help."
        }

        command = ""
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                Text(output)
                    .font(.system(size: 13, design: .monospaced))
                    .foregroundStyle(.green)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }

            HStack {
                Text("$")
                    .foregroundStyle(accent)
                    .font(.system(.body, design: .monospaced))

                TextField("Entre une commande...", text: $command)
                    .font(.system(.body, design: .monospaced))
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .onSubmit(runCommand)

                Button(action: runCommand) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundStyle(accent)
                }
            }
            .padding()
            .background(.secondary.opacity(0.12))
        }
    }
}

#Preview {
    ContentView()
}

