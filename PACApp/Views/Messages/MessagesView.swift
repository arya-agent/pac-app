import SwiftUI

struct MessagesView: View {
    @Environment(MessagesViewModel.self) private var vm
    @Environment(AppViewModel.self) private var appVM
    @State private var inputText = ""
    @State private var showNamePrompt = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if !vm.cloudKitAvailable {
                    HStack {
                        Image(systemName: "icloud.slash")
                        Text("Offline mode – messages are local only")
                            .font(.caption)
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .frame(maxWidth: .infinity)
                    .background(Color.orange)
                }

                messagesList

                inputBar
            }
            .navigationTitle("Group Chat")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task { await vm.fetchMessages() }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
            .sheet(isPresented: $showNamePrompt) {
                DisplayNameView()
            }
        }
    }

    private var messagesList: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: 8) {
                    if vm.isLoading && vm.messages.isEmpty {
                        ProgressView("Loading messages…")
                            .padding()
                    }
                    ForEach(vm.messages) { msg in
                        MessageBubble(message: msg,
                                      isOwn: msg.authorName == appVM.displayName)
                            .id(msg.id)
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
            }
            .onChange(of: vm.messages.count) { _, _ in
                if let last = vm.messages.last {
                    withAnimation {
                        proxy.scrollTo(last.id, anchor: .bottom)
                    }
                }
            }
        }
    }

    private var inputBar: some View {
        HStack(spacing: 10) {
            TextField("Message…", text: $inputText, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(1...4)
                .onTapGesture {
                    if !appVM.hasSetDisplayName {
                        showNamePrompt = true
                    }
                }

            Button {
                send()
            } label: {
                Image(systemName: "arrow.up.circle.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(inputText.trimmingCharacters(in: .whitespaces).isEmpty ? .gray : .accentColor)
            }
            .disabled(inputText.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(Color(.systemBackground).shadow(.drop(radius: 2, y: -1)))
    }

    private func send() {
        let text = inputText.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return }

        if !appVM.hasSetDisplayName {
            showNamePrompt = true
            return
        }

        inputText = ""
        Task {
            await vm.send(text: text, authorName: appVM.displayName)
        }
    }
}

struct MessageBubble: View {
    let message: Message
    let isOwn: Bool

    var body: some View {
        HStack {
            if isOwn { Spacer(minLength: 60) }

            VStack(alignment: isOwn ? .trailing : .leading, spacing: 3) {
                if !isOwn {
                    Text(message.authorName)
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 4)
                }

                Text(message.text)
                    .font(.body)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(isOwn ? Color.accentColor : Color(.secondarySystemFill))
                    .foregroundStyle(isOwn ? .white : .primary)
                    .clipShape(RoundedRectangle(cornerRadius: 18))

                Text(message.timeString)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .padding(.horizontal, 4)
            }

            if !isOwn { Spacer(minLength: 60) }
        }
    }
}
