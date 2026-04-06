import Vision
import UIKit

class OCRManager {
    func scanReceipt(image: UIImage, completion: @escaping (Double?) -> Void) {
        guard let cgImage = image.cgImage else { return }
        
        let request = VNRecognizeTextRequest { request, error in
            guard let observations = request.results as? [VNRecognizedTextObservation] else { return }
            
            let detectedText = observations.compactMap { $0.topCandidates(1).first?.string }
            
            // 간단한 금액 추출 로직: "Total" 키워드 주변의 숫자를 찾음
            for text in detectedText {
                if text.lowercased().contains("total") || text.contains("$") {
                    let numbers = text.filter("0123456789.".contains)
                    if let amount = Double(numbers) {
                        completion(amount)
                        return
                    }
                }
            }
            completion(nil)
        }
        
        request.recognitionLevel = .accurate
        let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        try? handler.perform([request])
    }
}
