
import SwiftUI

struct Project: Identifiable {
    let id = UUID()
    var name: String
    var code: String
}

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var projectName = ""
    @State private var showNewProject = false
    @State private var selectedProject: Project?
    @State private var projects = [
        Project(name: "My First App", code: """
        import SwiftUI

        struct ContentView: View {
            var body: some View {
                Text("Hello RobzTech!")
                    .font(.largeTitle)
            }
        }
        """)
    ]

    private let green = Color(red: 0.25, green: 1, blue: 0.45)

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.045, blue: 0.05)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                header

                if selectedTab == 0 {
                    home
                } else if selectedTab == 1 {
                    projectList
                } else {
                    settings
                }

                Spacer(minLength: 0)
                tabBar
            }
        }
        .preferredColorScheme(.dark)
        .sheet(item: $selectedProject) { project in
            EditorView(project: project)
        }
        .alert("Nouveau projet", isPresented: $showNewProject) {
            TextField("Nom du projet", text: $projectName)
            Button("Créer") {
                let name = projectName.trimmingCharacters(in: .whitespaces)
                guard !name.isEmpty else { return }
                projects.append(Project(name: name, code: """
                import SwiftUI

                struct ContentView: View {
                    var body: some View {
                        Text("Hello RobzTech!")
                    }
                }
                """))
                projectName = ""
                selectedTab = 1
            }
            Button("Annuler", role: .cancel) {}
        }
    }

    var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("ROBZTECH")
                    .font(.system(size: 13, weight: .bold))
                    .tracking(4)
                    .foregroundStyle(green)

                Text("X")
                    .font(.system(size: 30, weight: .black))
                    .foregroundStyle(.white)
            }

            Spacer()

            Image(systemName: "chevron.left.forwardslash.chevron.right")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(green)
                .padding(13)
                .background(.white.opacity(0.07))
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .padding()
    }

    var home: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("TON STUDIO.")
                        .font(.system(size: 29, weight: .black))
                        .foregroundStyle(.white)

                    Text("Crée tes propres applications iOS.")
                        .foregroundStyle(.gray)
                }

                Button {
                    showNewProject = true
                } label: {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text("NOUVEAU PROJET")
                            .fontWeight(.black)
                        Spacer()
                        Image(systemName: "arrow.right")
                    }
                    .foregroundStyle(.black)
                    .padding()
                    .background(green)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }

                Text("PROJETS RÉCENTS")
                    .font(.system(size: 13, weight: .bold))
                    .tracking(2)
                    .foregroundStyle(.gray)

                ForEach(projects) { project in
                    projectCard(project)
                }

                Text("ROBZTECH X • VERSION 1.0")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.gray)
            }
            .padding()
        }
    }

    func projectCard(_ project: Project) -> some View {
        Button {
            selectedProject = project
        } label: {
            HStack(spacing: 14) {
                Image(systemName: "app.badge")
                    .font(.title2)
                    .foregroundStyle(green)
                    .frame(width: 48, height: 48)
                    .background(green.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                VStack(alignment: .leading, spacing: 5) {
                    Text(project.name)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)

                    Text("Projet SwiftUI")
                        .font(.caption)
                        .foregroundStyle(.gray)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundStyle(.gray)
            }
            .padding()
            .background(.white.opacity(0.055))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    var projectList: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("MES PROJETS")
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                ForEach(projects) { project in
                    projectCard(project)
                }

                Button("＋ Créer un projet") {
                    showNewProject = true
                }
                .foregroundStyle(green)
            }
            .padding()
        }
    }

    var settings: some View {
        VStack(spacing: 20) {
            Text("PARAMÈTRES")
                .font(.title.bold())
                .foregroundStyle(.white)

            Label("ROBZTECH X", systemImage: "gearshape.fill")
                .foregroundStyle(green)

            Text("Version 1.0.0")
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    var tabBar: some View {
        HStack {
            tab("house.fill", title: "Accueil", index: 0)
            tab("folder.fill", title: "Projets", index: 1)
            tab("gearshape.fill", title: "Réglages", index: 2)
        }
        .padding(.vertical, 12)
        .background(.black.opacity(0.5))
    }

    func tab(_ icon: String, title: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 5) {
                Image(systemName: icon)
                Text(title).font(.system(size: 10, weight: .bold))
            }
            .foregroundStyle(selectedTab == index ? green : .gray)
            .frame(maxWidth: .infinity)
        }
    }
}

struct EditorView: View {
    @Environment(\.dismiss) var dismiss
    let project: Project
    @State private var code: String
    @State private var showPreview = false

    init(project: Project) {
        self.project = project
        _code = State(initialValue: project.code)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack {
                    Circle().fill(.red).frame(width: 9, height: 9)
                    Circle().fill(.yellow).frame(width: 9, height: 9)
                    Circle().fill(.green).frame(width: 9, height: 9)
                    Text("ContentView.swift")
                        .font(.caption.bold())
                        .foregroundStyle(.gray)
                    Spacer()
                    Text("SWIFT")
                        .font(.caption.bold())
                        .foregroundStyle(.green)
                }
                .padding()

                TextEditor(text: $code)
                    .font(.system(size: 13, design: .monospaced))
                    .scrollContentBackground(.hidden)
                    .foregroundStyle(.green)
                    .background(Color.black)
                    .padding(8)

                Button {
                    showPreview = true
                } label: {
                    Label("APERÇU", systemImage: "play.fill")
                        .fontWeight(.bold)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .padding()
            }
            .background(Color(red: 0.04, green: 0.05, blue: 0.06))
            .navigationTitle(project.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Fermer") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showPreview) {
                PreviewView()
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct PreviewView: View {
    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: "iphone")
                .font(.system(size: 55))
                .foregroundStyle(.green)

            Text("Aperçu ROBZTECH")
                .font(.title.bold())

            Text("L'aperçu interactif SwiftUI sera ajouté dans une prochaine version.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding()
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
