import Foundation

public enum EvaluatorRequestReasoningEffort: String, Codable, Hashable, CaseIterable, Sendable {
    case none
    case minimal
    case low
    case medium
    case high
    case xhigh
    case max
}