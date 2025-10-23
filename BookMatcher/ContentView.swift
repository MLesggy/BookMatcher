//
//  ContentView.swift
//  BookMatcher
//
//  Created by Apprenant145 on 22/10/2025.
//

import SwiftUI



struct ContentView: View {
    
    @State private var bookBoyfriend: [BookBoyfriend] = []
    @State private var currentIndex : Int = 0
    @State private var swipeDirection : SwipeCardView.SwipeDirection? = nil
    
    
    var body: some View {
        
        VStack{
            
            Text(" 🖤​Pick your book boyfriend 🖤​")
                .font(.title3)
                .padding(40)
            
            if currentIndex < bookBoyfriend.count {
                SwipeCardView(
                    boyfriend : bookBoyfriend[currentIndex],
                    swipeDirection : $swipeDirection,
                    onSwipeComplete : {
                        
                        currentIndex += 1
                    }
                )
                .id(bookBoyfriend[currentIndex].id)
            }else if currentIndex == bookBoyfriend.count {
                Text(" Plus de BookBoyfriend 😭")
                    .font(.title2)
                    .foregroundStyle(.gray)
            }
            //            bouton en bas
            HStack (spacing : 90){
                Button {
                    swipeDirection = .left
                } label : {
                    Image("purple-cross")
                        .resizable()
                        .frame(width : 60, height: 60)
                }
                Button {
                    swipeDirection = .right
                } label : {
                    Image("purple-heart")
                        .resizable()
                        .frame(width : 60, height: 60)
                }
            }
            .padding(.top, 30)
        }
        
        .onAppear {
            bookBoyfriend = DataLoader.loadBookBoyfriends()
            print("nombre de bb \(bookBoyfriend.count)")
        }
        
        
        
    }
    
}




#Preview {
    ContentView()
}



