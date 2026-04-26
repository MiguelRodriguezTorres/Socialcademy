//
//  NewPostForm.swift
//  Socialcademy
//
//  Created by Miguel Rodriguez on 4/25/26.
//

import SwiftUI

struct NewPostForm: View {
    @State private var post = Post(title: "", content: "", authorName: "")
    @State private var state = FormState.idle
    @Environment(\.dismiss) private var dismiss
    
    typealias CreateAction = (Post) async throws -> Void
    
    let createAction: CreateAction
    
    var body: some View {
        NavigationStack {
            Form {
                // Add form fields here
                Section {
                    TextField("Title", text: $post.title)
                    TextField("Author Name", text: $post.authorName)
                }
                Section("Content") {
                    TextEditor(text: $post.content)
                        .multilineTextAlignment(.leading)
                }
                
                Button(action: createPost) {
                    if state == .working {
                        ProgressView()
                    } else {
                        Text("Create Post")
                    }
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .padding()
                .listRowBackground(Color.accentColor)
            }
            .onSubmit(createPost)
            .navigationTitle("New Post")
        }
        .disabled(state == .working)
        .alert("Cannot Create Post", isPresented: $state.isError, actions: {}) {
            Text("Sorry, something went wrong.")
        }
    }
    
    private func createPost() {
        Task {
            state = .working
            do {
                try await createAction(post)
                dismiss()
            } catch {
                print("[NewPostForm] Cannot create post: \(error)")
                state = .error
            }
        }
    }
    
    enum FormState {
        case idle, working, error
        
        var isError: Bool {
            get {
                self == .error
            } set {
                guard !newValue else { return }
                self = .idle
            }
        }
    }
}

#Preview {
    NewPostForm(createAction: { _ in })
}
