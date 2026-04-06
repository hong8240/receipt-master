import SwiftUI
import UIKit

// 아이폰의 기본 카메라 화면을 SwiftUI에서 쓸 수 있게 해주는 연결 도구입니다.
struct ScannerView: UIViewControllerRepresentable {
    @Binding var isPresented: Bool
    @Binding var scannedAmount: Double
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera // 시뮬레이터라면 .photoLibrary로 바꿔야 테스트 가능합니다.
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ScannerView
        let ocrManager = OCRManager() // 우리가 2번에 만든 그 엔진!
        
        init(_ parent: ScannerView) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                // 사진을 찍으면 OCRManager에게 금액을 찾아달라고 시킵니다.
                ocrManager.scanReceipt(image: image) { amount in
                    DispatchQueue.main.async {
                        if let amount = amount {
                            self.parent.scannedAmount = amount
                        }
                        self.parent.isPresented = false
                    }
                }
            }
        }
    }
}
