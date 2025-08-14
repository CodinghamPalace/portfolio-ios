import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            AnimatedGradientBackground()
                .ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {
                    ProfileSection()
                    AboutSection()
                    SkillsSection()
                    ProjectsSection()
                    ContactSection()
                    Text("© 2025 Your Name").font(.footnote).foregroundColor(.secondary)
                }
                .padding()
            }
        }
    }
}

// MARK: - Sections

struct ProfileSection: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.white.opacity(0.6), lineWidth: 1)
                )
            HStack(spacing: 16) {
                Image("profile")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.8), lineWidth: 2))

                VStack(alignment: .leading, spacing: 8) {
                    Text("Your Name")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(LinearGradient(colors: [.pink, .blue], startPoint: .leading, endPoint: .trailing))
                    Text("Frontend Developer | Swift Enthusiast")
                        .font(.title3)
                        .foregroundColor(.pink)
                    HStack {
                        Button("Resume") { }
                            .buttonStyle(.borderedProminent)
                        Button("Contact") { }
                            .buttonStyle(.bordered)
                    }
                    HStack(spacing: 16) {
                        Link(destination: URL(string: "https://github.com/yourprofile")!) {
                            Image(systemName: "globe")
                        }
                        Link(destination: URL(string: "https://linkedin.com/in/yourprofile")!) {
                            Image(systemName: "link")
                        }
                        Link(destination: URL(string: "mailto:you@example.com")!) {
                            Image(systemName: "envelope.fill")
                        }
                    }
                    .foregroundStyle(.primary)
                }
                Spacer(minLength: 0)
            }
            .padding()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 180)
    }
}

struct AboutSection: View {
    var body: some View {
        SectionCard(title: "About Me", systemImage: "person.fill") {
            Text("Brief bio goes here. Passionate about building delightful UIs and learning new technologies.")
        }
    }
}

struct SkillsSection: View {
    let skills = ["HTML", "CSS", "JavaScript", "SwiftUI", "Git"]
    var body: some View {
        SectionCard(title: "Skills", systemImage: "hammer.fill") {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100), spacing: 12)], spacing: 12) {
                ForEach(skills, id: \.self) { skill in
                    HStack {
                        Image(systemName: "checkmark.seal.fill").foregroundColor(.green)
                        Text(skill)
                    }
                    .padding(8)
                    .frame(maxWidth: .infinity)
                    .background(.thinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
    }
}

struct ProjectsSection: View {
    struct Project: Identifiable { let id = UUID(); let title: String; let image: String; let url: String }
    let projects: [Project] = [
        .init(title: "Recipe Finder", image: "project1", url: "https://example.com"),
        .init(title: "To-Do App", image: "project2", url: "https://example.com"),
        .init(title: "E-Commerce", image: "project3", url: "https://example.com")
    ]
    var body: some View {
        SectionCard(title: "Projects", systemImage: "folder.fill") {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(projects) { p in
                    ZStack(alignment: .bottomLeading) {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.thinMaterial)
                            .frame(height: 140)
                        VStack(alignment: .leading, spacing: 6) {
                            Text(p.title).bold()
                            Link("Open", destination: URL(string: p.url)!)
                                .font(.caption)
                        }
                        .padding()
                    }
                }
            }
        }
    }
}

struct ContactSection: View {
    var body: some View {
        SectionCard(title: "Contact", systemImage: "paperplane.fill") {
            VStack(spacing: 12) {
                HStack(spacing: 12) {
                    Image(systemName: "envelope.fill").foregroundColor(.orange)
                    Text("you@example.com")
                    Spacer()
                }
                HStack(spacing: 12) {
                    Image(systemName: "link").foregroundColor(.blue)
                    Text("linkedin.com/in/yourprofile")
                    Spacer()
                }
            }
        }
    }
}

struct SectionCard<Content: View>: View {
    let title: String
    let systemImage: String
    @ViewBuilder let content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                ZStack {
                    Circle().fill(.ultraThinMaterial).frame(width: 36, height: 36)
                    Image(systemName: systemImage)
                }
                Text(title).font(.title2).bold()
            }
            content
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.6), lineWidth: 1)
                )
        )
    }
}

// MARK: - Animated Gradient

struct AnimatedGradientBackground: View {
    @State private var animate = false
    var body: some View {
        LinearGradient(colors: [.init(red: 110/255, green: 56/255, blue: 45/255), .pink, .yellow, .blue, .indigo, .blue], startPoint: animate ? .topLeading : .bottomTrailing, endPoint: animate ? .bottomTrailing : .topLeading)
            .animation(.easeInOut(duration: 12).repeatForever(autoreverses: true), value: animate)
            .onAppear { animate = true }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
