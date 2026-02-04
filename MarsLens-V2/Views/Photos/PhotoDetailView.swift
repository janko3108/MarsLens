//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI
import NukeUI
import PhotosUI
internal import Nuke

struct PhotoDetailView: View {
    let photo: RoverPhoto
    @EnvironmentObject var favorites: FavoritesStore

    @State private var isFullscreen = false
    @State private var heartBurst = false
    @State private var offset: CGFloat = 0

    
    @State private var loadedImage: UIImage?
    @State private var isSharing = false
    @State private var showSaveAlert = false
    @State private var saveError: PhotoSaveError?

    private var isFavorite: Bool {
        favorites.isFavorite(photo)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                ZStack {

                   
                    LazyImage(url: photo.imageURL) { state in
                        if let image = state.image {
                            image
                                .resizable()
                                .scaledToFit()
                                .onAppear {
                                    if let ui = state.imageContainer?.image as? UIImage {
                                        loadedImage = ui
                                    }
                                }
                                .onTapGesture {
                                    withAnimation(.easeInOut) { isFullscreen.toggle() }
                                }

                        } else if state.error != nil {
                            Color.gray.opacity(0.3)

                        } else {
                            ProgressView()
                        }
                    }
                    .gesture(dragGesture)
                    .offset(x: offset)
                    .animation(.spring(response: 0.35, dampingFraction: 0.75), value: offset)

                    
                    if heartBurst {
                        Image(systemName: "heart.fill")
                            .font(.system(size: 140))
                            .foregroundColor(.white)
                            .shadow(color: .red.opacity(0.7), radius: 20)
                            .scaleEffect(heartBurst ? 1.0 : 0.3)
                            .opacity(heartBurst ? 1.0 : 0.0)
                            .animation(.spring(response: 0.45, dampingFraction: 0.6), value: heartBurst)
                    }
                }
                .padding(.horizontal)


               
                if isFavorite {
                    HStack(spacing: 8) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.red)
                        Text("Saved to Favorites")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding(.vertical, 6)
                    .padding(.horizontal, 12)
                    .background(.white.opacity(0.10))
                    .cornerRadius(12)
                    .transition(.opacity)
                }


                
                VStack(alignment: .leading, spacing: 16) {
                    Text(photo.roverName)
                        .font(.system(size: 30, weight: .bold, design: .rounded))
                        .foregroundColor(.white)

                    infoRow("Camera", "\(photo.cameraFullName) (\(photo.cameraName))")
                    infoRow("Earth Date", photo.earthDateFormatted)
                    infoRow("Sol", "\(photo.sol)")
                    infoRow("Photo ID", "\(photo.id)")

                    Divider().background(Color.white.opacity(0.2))

                    Text("Rover Information")
                        .font(.headline)
                        .foregroundColor(.white)

                    infoRow("Launch Date", photo.roverLaunchDate)
                    infoRow("Landing Date", photo.roverLandingDate)
                    infoRow("Status", photo.roverStatus.capitalized)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)


                

                HStack(spacing: 16) {

                    
                    Button {
                        isSharing = true
                    } label: {
                        actionButtonLabel(icon: "square.and.arrow.up", text: "Share")
                    }
                    .disabled(loadedImage == nil)

                    
                    Button {
                        saveToPhotos()
                    } label: {
                        actionButtonLabel(icon: "square.and.arrow.down", text: "Save")
                    }
                    .disabled(loadedImage == nil)
                }
                .padding(.horizontal)
                .padding(.bottom, 40)

            }
        }
        .background(
            LinearGradient(colors: [Theme.spaceBlack, Theme.deepSpace],
                           startPoint: .top,
                           endPoint: .bottom)
            .ignoresSafeArea()
        )
        .navigationTitle("Photo Details")
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $isFullscreen) {
            FullscreenPhotoView(photo: photo, isFullscreen: $isFullscreen)
        }

        
        .sheet(isPresented: $isSharing) {
            if let img = loadedImage {
                ShareSheet(activityItems: [img, shareCaption])
            }
        }

        
        .alert("Save to Photos", isPresented: Binding(
            get: { showSaveAlert },
            set: { _ in showSaveAlert = false }
        )) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(saveError?.message ?? "Saved successfully.")
        }
    }



   
    private func actionButtonLabel(icon: String, text: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
            Text(text)
        }
        .font(.subheadline.weight(.semibold))
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.10))
        .cornerRadius(12)
    }



    
    private var shareCaption: String {
        "\(photo.roverName) • Sol \(photo.sol)\n\(photo.cameraFullName)"
    }



    
    private func saveToPhotos() {
        guard let img = loadedImage else {
            saveError = .notLoaded
            showSaveAlert = true
            return
        }

        PHPhotoLibrary.requestAuthorization(for: .addOnly) { status in
            DispatchQueue.main.async {
                if status == .authorized || status == .limited {
                    UIImageWriteToSavedPhotosAlbum(img, nil, nil, nil)
                    saveError = nil
                } else {
                    saveError = .denied
                }
                showSaveAlert = true
            }
        }
    }



    
    private func infoRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label + ":")
                .font(.subheadline)
                .foregroundColor(.gray)

            Spacer()

            Text(value)
                .font(.subheadline)
                .foregroundColor(.white)
        }
    }


    
    private var dragGesture: some Gesture {
        DragGesture()
            .onChanged { g in offset = g.translation.width }
            .onEnded { g in handleSwipe(g.translation.width) }
    }

    private func handleSwipe(_ translation: CGFloat) {
        let threshold: CGFloat = 100

        if translation > threshold {
            if !isFavorite {
                favorites.add(photo.id)
                triggerHeartBurst()
                hapticSuccess()
            }
            animateSwipe(direction: 1)

        } else if translation < -threshold {
            if isFavorite {
                favorites.remove(photo.id)
                hapticWarning()
            }
            animateSwipe(direction: -1)

        } else {
            offset = 0
        }
    }

    private func animateSwipe(direction: CGFloat) {
        withAnimation(.spring()) {
            offset = direction * UIScreen.main.bounds.width
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            offset = 0
        }
    }


    
    private func triggerHeartBurst() {
        heartBurst = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            withAnimation { heartBurst = false }
        }
    }


    
    private func hapticSuccess() {
        let gen = UINotificationFeedbackGenerator()
        gen.notificationOccurred(.success)
    }

    private func hapticWarning() {
        let gen = UINotificationFeedbackGenerator()
        gen.notificationOccurred(.warning)
    }
}
