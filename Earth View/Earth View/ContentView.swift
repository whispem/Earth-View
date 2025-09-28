//
//  ContentView.swift
//  Earth View
//
//  Created by Emilie on 19/09/2025.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
           
            EarthTexturedView()
        }
        .background(Color.black) 
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
