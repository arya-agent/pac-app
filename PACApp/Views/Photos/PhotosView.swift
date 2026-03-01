import SwiftUI
import PhotosUI

struct PhotosView: View {
    @Environment(PhotosViewModel.self) private var vm
    @Environment(AppViewModel.self) private var appVM
    @State private var showSourcePicker = false
    @State private var showCamera = false
    @State private var showLibrary = false
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var pendingImage: UIImage?
    @State private var showCaptionSheet = false
    @State private var captionText = ""
    @State private var selectedFullPhoto: SharedPhoto?

    private let columns = [
        GridItem(.adaptive(minimum: 150, maximum: 200), spacing: 3)
    ]

    var body: some View {
        NavigationStack {
            Group {
                if vm.photos.isEmpty && !vm.isLoading {
                    ContentUnavailableView(
                        "No Photos Yet",
                        systemImage: "photo.on.rectangle.angled",
                        description: Text("Be the first to share a photo!")
                    )
                } else {
                    photoGrid
                }
            }
            .navigationTitle("Photos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSourcePicker = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                    }
                }
            }
            .overlay(alignment: .bottomTrailing) {
                if vm.isLoading {
                    ProgressView()
                        .padding()
                        .background(Material.regular)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .padding()
                }
            }
        }
        .confirmationDialog("Add Photo", isPresented: $showSourcePicker) {
            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                Button("Take Photo") { showCamera = true }
            }
            Button("Choose from Library") { showLibrary = true }
        }
        .sheet(isPresented: $showCamera) {
            CameraPicker(sourceType: .camera) { image in
                pendingImage = image
                showCaptionSheet = true
            }
        }
        .photosPicker(isPresented: $showLibrary,
                      selection: $selectedPhotoItem,
                      matching: .images)
        .onChange(of: selectedPhotoItem) { _, item in
            guard let item else { return }
            Task {
                if let data = try? await item.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    pendingImage = image
                    selectedPhotoItem = nil
                    showCaptionSheet = true
                }
            }
        }
        .sheet(isPresented: $showCaptionSheet) {
            captionEntrySheet
        }
        .sheet(item: $selectedFullPhoto) { photo in
            PhotoDetailView(photo: photo)
        }
    }

    private var photoGrid: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 3) {
                ForEach(vm.photos) { photo in
                    PhotoCell(photo: photo)
                        .onTapGesture {
                            selectedFullPhoto = photo
                        }
                }
            }
        }
    }

    private var captionEntrySheet: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if let img = pendingImage {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 300)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                TextField("Add a caption…", text: $captionText, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(2...4)
                    .padding(.horizontal)

                Spacer()
            }
            .padding(.top)
            .navigationTitle("New Photo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        pendingImage = nil
                        captionText = ""
                        showCaptionSheet = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Share") {
                        guard let img = pendingImage else { return }
                        let caption = captionText
                        let author = appVM.hasSetDisplayName ? appVM.displayName : "Anonymous"
                        showCaptionSheet = false
                        pendingImage = nil
                        captionText = ""
                        Task {
                            await vm.upload(image: img, caption: caption, authorName: author)
                        }
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

struct PhotoCell: View {
    let photo: SharedPhoto

    var body: some View {
        ZStack {
            if let img = photo.image {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 150, height: 150)
                    .clipped()
            } else {
                Rectangle()
                    .fill(Color(.secondarySystemFill))
                    .frame(width: 150, height: 150)
                    .overlay {
                        if photo.isLoading {
                            ProgressView()
                        } else {
                            Image(systemName: "photo")
                                .foregroundStyle(.tertiary)
                        }
                    }
            }

            if !photo.authorName.isEmpty {
                VStack {
                    Spacer()
                    HStack {
                        Text(photo.authorName)
                            .font(.caption2.weight(.medium))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                        Spacer()
                    }
                    .padding(.horizontal, 6)
                    .padding(.bottom, 4)
                    .background(
                        LinearGradient(
                            colors: [.clear, .black.opacity(0.6)],
                            startPoint: .top, endPoint: .bottom
                        )
                    )
                }
            }
        }
        .frame(width: 150, height: 150)
        .clipShape(Rectangle())
    }
}

struct PhotoDetailView: View {
    let photo: SharedPhoto
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    if let img = photo.image {
                        Image(uiImage: img)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                    }

                    if !photo.caption.isEmpty {
                        Text(photo.caption)
                            .font(.body)
                            .padding(.horizontal)
                    }

                    HStack {
                        Label(photo.authorName, systemImage: "person.circle")
                        Spacer()
                        Text(photo.timeString)
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
                }
            }
            .navigationTitle("Photo")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
