//
//  PollingService.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

@MainActor
final class PollingService {

    private var task: Task<Void, Never>?

    func start<T>(interval: Duration = .seconds(60),
                  fetch: @escaping @Sendable () async throws -> T,
                  onUpdate: @escaping @MainActor (T) -> Void,
                  onError: @MainActor @escaping @Sendable (Error) -> Void = { _ in }) {

        stop()
        task = Task {
            while !Task.isCancelled {
                do {
                    let value = try await fetch()
                    guard !Task.isCancelled else { return }
                    onUpdate(value)
                } catch {
                    onError(error)
                }
                
                try? await Task.sleep(
                    for: interval
                )
            }
        }
    }

    func stop() {
        task?.cancel()
        task = nil
    }
}
