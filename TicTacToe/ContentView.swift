//
//  ContentView.swift
//  TicTacToe
//
//  Created by Viggo Ipsen on 2026-06-30.
//

import SwiftUI

struct ContentView: View{
    
    @State private var board = Array(repeating: "", count: 9)
    @State private var currentPlayer = "X"
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack {
            
            Text("Tic Tac Toe")
                .font(Font.largeTitle)
                .padding(20)
            
            Text("Player: \(currentPlayer)")
                .font(.title2)
            
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(0..<9, id: \.self){ index in
                    Button {
                        
                        if board[index] == "" {
                            board[index] = currentPlayer
                            currentPlayer = currentPlayer == "X" ? "O" : "X"
                        }
                        
                    } label: {
                        ZStack{
                            Rectangle()
                                .fill(Color.blue.opacity(0.2))
                                .frame(width: 100, height: 100)
                            
                            Text(board[index])
                                .font(.system(size: 50))
                                .bold()
                            
                        }
                    }
                    
                }
                
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
