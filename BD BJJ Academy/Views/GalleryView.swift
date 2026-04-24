import SwiftUI

struct GalleryView: View {
    @State private var selectedPhoto: GalleryItem?
    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(AcademyContent.gallery) { photo in
                        Button {
                            selectedPhoto = photo
                        } label: {
                            GalleryTile(photo: photo)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .background(AppColors.background)
            .navigationTitle("Gallery")
            .sheet(item: $selectedPhoto) { photo in
                GalleryDetail(photo: photo)
            }
        }
    }
}

private struct GalleryTile: View {
    let photo: GalleryItem

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack {
                LinearGradient(
                    colors: [photo.color.opacity(0.85), AppColors.deepBlue],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                Image(systemName: photo.systemImage)
                    .font(.system(size: 36, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .frame(height: 128)
            .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

            Text(photo.title)
                .font(.headline)
                .foregroundStyle(.primary)

            Text(photo.category)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .padding(10)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 26, style: .continuous))
    }
}

private struct GalleryDetail: View {
    let photo: GalleryItem
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 22) {
                ZStack {
                    LinearGradient(colors: [photo.color, AppColors.deepBlue], startPoint: .top, endPoint: .bottom)
                    Image(systemName: photo.systemImage)
                        .font(.system(size: 92, weight: .bold))
                        .foregroundStyle(.white)
                }
                .frame(maxWidth: .infinity, minHeight: 320)
                .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
                .padding(.horizontal)

                Text(photo.title)
                    .font(.largeTitle.bold())

                Text("Prototype gallery placeholder for \(photo.category.lowercased()). Replace these generated tiles with approved academy photos or Instagram imports.")
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                ShareLink(item: "BD BJJ Academy - \(photo.title)") {
                    Label("Share", systemImage: "square.and.arrow.up")
                }
                .buttonStyle(PrimaryButtonStyle())

                Spacer()
            }
            .padding(.top)
            .background(AppColors.background)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
