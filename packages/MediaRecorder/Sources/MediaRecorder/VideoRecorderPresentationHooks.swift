import AppAnalytics
import TelegramContext
import ChatModeTypes
import InputDataUI

public struct VideoRecorderPresentationHooks {
    public typealias Present = (
        any AccountContextProtocol,
        ChatRecordingVideoState,
        @escaping ([MediaSenderContainer]) -> Void,
        (([MediaSenderContainer], AnalyticsRecordingRequest?) -> Void)?,
        @escaping () -> Void
    ) -> LoomScreenModal?

    public let present: Present
    public let currentModal: () -> LoomScreenModal?

    public init(present: @escaping Present = { _, _, _, _, _ in nil }, currentModal: @escaping () -> LoomScreenModal? = { nil }) {
        self.present = present
        self.currentModal = currentModal
    }

    public func closeModal() { currentModal()?.close() }

    public static var shared = VideoRecorderPresentationHooks()
}
