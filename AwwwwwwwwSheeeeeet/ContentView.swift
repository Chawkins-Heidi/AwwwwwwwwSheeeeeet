//
//  ContentView.swift
//  AwwwwwwwwSheeeeeet
//
//  Created by Chris Hawkins on 31/07/2025.
//

import SwiftUI

struct ContentView: View {
    @State var showingSheetA = false
    @State var showingSheetB = false
    @State var alertShowing = false
    
    var body: some View {
        VStack {
            Button("Sheet A") {
                showingSheetA = true
            }
            Button("Sheet B") {
                showingSheetB = true
            }
            Button("Show Alert From Root") {
                alertShowing = true
            }
        }
        .padding()
        .sheet(isPresented: $showingSheetA) {
            SheetA()
        }
        .sheet(isPresented: $showingSheetB) {
            SheetB(rootAlertShowing: $alertShowing)
        }
        .alert("Hello From Content View", isPresented: $alertShowing) {
            Button("Okay") {
                print("lol")
            }
        } message: {
            Text("Message")
        }

    }
}

struct SheetA: View {
    var body: some View {
        Text("Sheet A")
    }
}

struct SheetB: View {
    @State var alertShowing = false
    @Binding var rootAlertShowing: Bool
    
    var body: some View {
        Text("Sheet B")
        Button("Show Alert From Sheet B") {
          alertShowing = true
        }
        Button("Show Alert From Root") {
          rootAlertShowing = true
        }
        .alert("Hello from Sheet B", isPresented: $alertShowing) {
            Button("Okay") {
                print("lol")
            }
        } message: {
            Text("Message")
        }

    }
}

#Preview {
    ContentView()
}
