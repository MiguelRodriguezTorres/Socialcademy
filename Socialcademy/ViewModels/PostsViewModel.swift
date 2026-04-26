//
//  PostsViewModel.swift
//  Socialcademy
//
//  Created by Miguel Rodriguez on 4/26/26.
//

import Foundation
import Combine

@MainActor
class PostsViewModel: ObservableObject {
    @Published var posts = [Post.testPost]
    
    func makeCreateAction() -> NewPostForm.CreateAction {
        return { [weak self] post in
            try await PostRepository.create(post)
            self?.posts.insert(post, at: 0)
        }
    }
}
