# Navigation

> [100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui) · Day 43–46 · Project 9

링크를 눌러 화면을 쌓고, 앱을 다시 열어 이전 탐색 위치로 돌아가는 SwiftUI 실습입니다. 화면을 몇 단계 열었는지는 앱이 저장하고, 각 화면의 제목은 그 화면에서 직접 편집합니다.

## 주요 기능

- **Go to Random Number**를 누를 때마다 1~1,000 사이의 정수를 경로에 추가하고 다음 화면으로 이동합니다. 숫자는 화면 이동에만 사용하며, 각 화면의 기본 제목은 `Navigation`입니다.
- 뒤로 가기 버튼으로 한 단계 돌아가거나, **Home**으로 첫 화면까지 한 번에 돌아갑니다.
- 내비게이션 바의 제목 메뉴에서 **Rename**을 선택해 현재 화면의 제목을 바꿉니다.
- 앱을 종료했다가 다시 열면 저장된 경로로 화면 스택을 복원합니다.

## 핵심 학습 내용

| 개념 | 적용 내용 |
| :--- | :--- |
| `NavigationLink(value:)`, `.navigationDestination(for:)` | 링크는 정수를 전달하고, `Int.self`로 등록한 클로저가 그 정수로 다음 `DetailView`를 만듭니다. |
| `NavigationPath`, `@Binding` | `NavigationStack`과 각 `DetailView`가 같은 `PathStore.path`에 바인딩됩니다. 뒤로 가기와 **Home**은 모두 이 경로를 변경합니다. |
| `@Observable`, `@State` | `ContentView`가 `PathStore`를 소유합니다. 각 상세 화면은 자신의 제목을 별도 `@State`로 관리합니다. |
| `NavigationPath.CodableRepresentation` | 경로 안의 값이 모두 `Codable`이면 `path.codable`로 저장용 표현을 얻을 수 있습니다. 앱은 이를 JSON으로 인코딩합니다. |
| `.navigationTitle($title)`, `ToolbarItem` | 인라인 제목 편집은 해당 화면의 `title`을 갱신합니다. **Home**은 `.navigation` 배치에 두고, 내비게이션 바에는 파란 배경과 다크 색상 구성을 적용했습니다. |

## 구현 및 학습 기록

### Day 44 · 경로를 비워 첫 화면으로 돌아가기

`ContentView`의 첫 번째 `DetailView(number: 0, …)`는 루트입니다. 예를 들어 링크로 17과 82를 차례로 전달하면 경로에는 두 값이 들어갑니다. 뒤로 가기를 누르면 82가 빠지고, **Home**을 누르면 `path = NavigationPath()`가 실행되어 루트만 남습니다. 어느 상세 화면에서 눌러도 같은 결과가 나오는 이유는 `@Binding`이 루트에서 소유한 경로를 가리키기 때문입니다.

`PathStore`는 경로가 바뀔 때마다 `didSet`에서 문서 디렉터리의 `SavedPath` 파일에 기록합니다. 다음 실행 때는 파일에서 읽은 값으로 `NavigationPath`를 재구성합니다. 첫 실행이거나 파일을 읽거나 디코딩할 수 없으면 빈 경로에서 시작합니다.

### Day 45 · 화면마다 제목 편집하기

기존에는 선택한 숫자로 제목을 만들었습니다. 현재는 각 `DetailView`가 `@State var title = "Navigation"`을 가지며, `.navigationTitle($title)`을 통해 사용자가 편집한 값을 받습니다. 상위 화면으로 돌아오면 그 화면이 갖고 있던 제목이 다시 보입니다. 앱을 재실행하면 경로의 정수들로 화면이 새로 만들어져 제목은 기본값으로 시작합니다.

### Day 46 · 두 프로젝트에 적용하기

| 프로젝트 | 적용한 내용 |
| :--- | :--- |
| [iExpense](../iExpense/README.md) | 목록의 링크로 지출 입력 화면을 열고, 편집 가능한 내비게이션 제목을 지출 이름으로 사용했습니다. |
| [Moonshot](../Moonshot/README.md) | 미션과 승무원을 링크의 값으로 전달하고, 각 타입에 맞는 상세 화면을 등록했습니다. |

## 실행 방법

1. `Navigation.xcodeproj`를 Xcode에서 열고 `Navigation` 스킴과 iOS 27.2 이상 기기를 선택합니다.
2. `⌘R`로 실행하고 **Go to Random Number**를 두 번 누릅니다.
3. 상세 화면에서 앱을 종료한 뒤 다시 실행합니다. 뒤로 가기로 이전 화면으로 이동하고, **Home**으로 루트에 돌아가는지 확인합니다.

## 실행 화면

iPhone 18 Pro · iOS 27.2 · 라이트 모드 · 9:41

| 루트 화면 | 링크로 연 상세 화면 | 상세 화면의 제목 메뉴 |
| :---: | :---: | :---: |
| <img src="./Screenshots/01-root.png" alt="Home과 무작위 숫자 링크가 있는 루트 화면" width="240"> | <img src="./Screenshots/02-detail.png" alt="뒤로 가기와 Home 버튼이 함께 있는 상세 화면" width="240"> | <img src="./Screenshots/03-rename.png" alt="내비게이션 제목에서 연 Rename 메뉴" width="240"> |

## 향후 개선 방향

- [x] 앱 재실행 시 탐색 경로 복원
- [x] 각 화면의 제목 편집
- [ ] 저장 파일이 없거나 손상됐을 때 빈 경로로 시작하는 동작을 테스트로 검증

---

[전체 학습 목차로 돌아가기](../README.md)
