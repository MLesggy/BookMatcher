//
//  SwipeCardView.swift
//  BookMatcher
//
//  Created by Apprenant145 on 22/10/2025.
//

import SwiftUI

struct BookBoyfriend : Codable, Identifiable{
    let id: Int
    let name: String
    let age: Int
    let imageName: String
}

struct SwipeCardView: View {
    
    //    declaration des variables
    let boyfriend: BookBoyfriend
    @Binding var swipeDirection : SwipeDirection?
    var onSwipeComplete: () -> Void
    
    @State private var offset: CGSize = .zero
    @State private var isGone: Bool = false
    
    enum SwipeDirection {
        case left, right
    }
    
    var body: some View {
        
        
        ZStack(alignment: .bottom) {
            
            Image(boyfriend.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 300, height: 450)
                .clipped()
                .cornerRadius(20)
                .shadow(radius: 10)
            
            Text(boyfriend.name)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.bottom, 20)
                .frame(maxWidth : .infinity)
            
        }
        
        .offset(offset)
        .opacity(isGone ? 0 : 1)
        .animation(.spring(), value: offset)
        .onChange(of: swipeDirection){
            if let direction = swipeDirection{
                swipe(direction)
            }
            }
        }
           
    
//    fonction pour l'animation de swipe
    private func swipe(_ direction: SwipeDirection) {
        withAnimation{
            switch direction {
            case .left:
                offset = CGSize(width: -1000, height: 0)
            case .right:
                offset = CGSize(width: 1000, height: 0)
            }
            isGone = true
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            onSwipeComplete()
            swipeDirection = nil
        }
    }
}
    
    
#Preview {
    SwipeCardView(
        boyfriend: BookBoyfriend(id: 1, name : "rhysand", age: 500, imageName: "rhysand"), swipeDirection: .constant(nil),
        onSwipeComplete: {}
    )
}
    
    


