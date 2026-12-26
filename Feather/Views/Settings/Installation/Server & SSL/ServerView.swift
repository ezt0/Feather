//
//  ServerView.swift
//  Feather
//
//  Created by samara on 6.05.2025.
//

import SwiftUI

// MARK: - View
struct ServerView: View {
	// MARK: Body
	var body: some View {
		Section {
			Text(.localized("The installation page and IPA are served by Feather on your local network over HTTP. iOS may reject OTA installation without trusted HTTPS; use the paired-device method if that happens."))
		}
	}
}
