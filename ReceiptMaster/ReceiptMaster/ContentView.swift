import SwiftUI

// 1. 데이터 구조 (파일 맨 위, struct 바깥에 있어도 괜찮습니다)
struct Settlement: Identifiable {
    let id = UUID()
    let amount: Double
}

struct ContentView: View {
    // 1. 상태 변수 설정
    @State private var isShowingScanner = false
    @State private var scannedAmount: Double = 0.0 // 스캔된 총 금액 (달러)
    @State private var numberOfPeople = 2           // 나눌 인원수 (기본 2명)

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                
                // 2. 상단: 인식된 총 금액 표시 구역
                VStack(spacing: 8) {
                    Text("Total Scanned Amount")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    // 소수점 2자리까지 달러로 표시
                    Text("$\(String(format: "%.2f", scannedAmount))")
                        .font(.system(size: 45, weight: .bold, design: .rounded))
                        .foregroundColor(.primary)
                }
                .padding(.top, 40)

                Divider()
                    .padding(.horizontal)

                // 3. 중간: 1/N 계산 및 인원 조절 구역
                VStack(spacing: 25) {
                    // 인원수 조절 스텝퍼
                    Stepper(value: $numberOfPeople, in: 1...20) {
                        HStack {
                            Image(systemName: "person.2.fill")
                            Text("Split with: \(numberOfPeople) people")
                                .font(.headline)
                        }
                    }
                    .padding(.horizontal, 30)

                    // 1인당 내야 할 금액 결과창
                    VStack(spacing: 10) {
                        Text("Each Person Pays")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        // 계산식: 총액 / 인원수 (0 나누기 방지)
                        let perPerson = scannedAmount / Double(max(1, numberOfPeople))
                        
                        Text("$\(String(format: "%.2f", perPerson))")
                            .font(.title)
                            .bold()
                            .foregroundColor(.blue)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color(.systemGray6))
                            .cornerRadius(15)
                    }
                    .padding(.horizontal)
                }

                Spacer()

                // 4. 하단: 영수증 스캔 버튼
                Button(action: {
                    isShowingScanner = true
                }) {
                    HStack {
                        Image(systemName: "camera.viewfinder")
                        Text("Scan Receipt")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(15)
                    .padding(.horizontal)
                }
                .padding(.bottom, 20)
            }
            .navigationTitle("Receipt Splitter")
            // 5. 카메라 스캐너 연결
            .sheet(isPresented: $isShowingScanner) {
                ScannerView(isPresented: $isShowingScanner, scannedAmount: $scannedAmount)
            }
        }
    }
}
