# RoutineNote

> [100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui) · Day 47 · [Projects 7–9 마일스톤 과제](https://www.hackingwithswift.com/guide/ios-swiftui/4/3/challenge)

독서, 운동처럼 반복하고 싶은 활동을 등록하고 지금까지 몇 번 실천했는지 기록하는 SwiftUI 앱입니다. 각 루틴에 색상과 아이콘을 지정해 목록에서 쉽게 구분할 수 있습니다.

## 주요 기능

- 제목과 설명을 입력하고 6가지 색상과 20가지 SF Symbols 중에서 루틴 배지를 꾸밉니다.
- 목록에서 루틴별 누적 횟수를 확인하고, 카드를 눌러 상세 설명을 읽습니다.
- 상세 화면의 **Complete**를 누르면 완료 횟수가 1 증가합니다. 실수로 기록했을 때는 **Cancel**로 1회 되돌릴 수 있고, 횟수는 0 아래로 내려가지 않습니다.
- 연필 버튼으로 루틴을 편집하고 변경 사항을 저장하거나 취소합니다. 삭제할 때는 확인 창을 거칩니다.
- 앱을 다시 열면 저장한 루틴의 색상, 아이콘, 완료 횟수가 복원됩니다.

## 핵심 학습 내용

| 개념 | 적용 내용 |
| :--- | :--- |
| `@Observable`, `@State` | `ContentView`가 `RoutinesList` 인스턴스를 소유하고, 목록과 상세 화면은 같은 배열의 데이터를 사용합니다. |
| `NavigationLink(value:)`, `UUID` | 카드가 전달한 ID로 배열에서 루틴을 찾아 `$routinesList.routines[index]`를 상세 화면에 전달합니다. |
| `@Binding`, `@State` | 상세 화면은 바인딩으로 완료 횟수를 즉시 바꾸고, 편집 화면은 입력값을 `draft`에 보관했다가 저장할 때 반영합니다. |
| `Codable`, `UserDefaults` | `routines` 배열이 바뀌면 `didSet`에서 JSON으로 인코딩해 `"Routines"` 키에 저장합니다. 다음 실행 때 같은 키에서 `[Routine]`을 복원합니다. |
| `CaseIterable`, 재사용 뷰 | 추가·편집 화면이 색상 선택기, 심볼 선택기, 배지 뷰를 공유합니다. 선택기는 enum의 `allCases`로 선택지를 만들고 배지는 현재 선택을 보여 줍니다. |

## 구현 및 학습 기록

### 과제 외 직접 구현한 기능

Day 47 과제에서는 제목과 설명으로 루틴을 등록하고 목록에 표시하도록 했습니다. 심화 단계에서는 상세 화면의 설명과 완료 횟수, 횟수를 늘리는 버튼, `Codable`과 `UserDefaults`를 활용한 저장·복원을 제시했습니다. [과제 원문](https://www.hackingwithswift.com/guide/ios-swiftui/4/3/challenge)

| 직접 추가한 기능 | 구현 내용 |
| :--- | :--- |
| 배지 꾸미기와 미리보기 | 6가지 색상과 20가지 SF Symbols를 조합할 수 있습니다. 추가·편집 화면에서 선택을 바꾸면 상단 배지에 바로 반영됩니다. |
| 목록 카드에 진행 상황 표시 | 카드에 루틴별 색상, 심볼, 누적 횟수를 함께 표시해 목록에서도 각 루틴의 실천 횟수를 확인할 수 있습니다. |
| 완료 1회 되돌리기 | 상세 화면의 **Cancel**은 잘못 기록한 완료를 한 번 되돌립니다. `completionCount`가 0일 때는 그대로 유지합니다. |
| 루틴 수정과 편집 취소 | 기존 제목·설명·색상·심볼을 `draft`에 복사합니다. 확인을 누르면 원본에 반영하고, 취소하면 편집 전 값이 유지됩니다. |
| 삭제 전 확인 | 휴지통을 누르면 **Delete Routine?** 알림이 열립니다. 취소하면 상세 화면에 머물고, **Delete**를 누르면 해당 ID의 루틴을 목록에서 삭제합니다. |
| 빈 제목 저장 방지 | 추가·편집 화면 모두 제목에서 공백과 줄바꿈을 제거해 검사합니다. 결과가 비어 있으면 입력 창을 유지해 제목을 다시 작성할 수 있습니다. |

### 문제 해결 과정

#### 1. SwiftUI의 `Color`를 루틴과 함께 저장하기

- **문제 상황** — 선택한 색상을 `Routine`의 `Color` 프로퍼티에 담으려 하자 `Routine`의 `Codable` 구현을 자동으로 합성할 수 없었습니다.
- **발생 원인** — `Codable` 자동 합성에는 인코딩·디코딩 대상인 저장 프로퍼티의 타입도 해당 프로토콜을 준수해야 합니다. SwiftUI의 `Color`는 `Codable`을 준수하지 않습니다.
- **해결 방법** — 팔레트의 여섯 색을 `enum RoutineColor: String, Codable, CaseIterable`로 정의하고 모델에는 선택한 케이스를 저장했습니다. 화면은 아래 계산 프로퍼티를 통해 해당 케이스에 대응하는 `Color`를 얻습니다.

  ```swift
  // Routine.swift
  var routineColor: RoutineColor

  var color: Color {
      routineColor.color
  }
  ```

- **새롭게 이해한 내용** — 파란색을 선택하면 JSON에는 `"routineColor": "blue"`가 기록됩니다. 복원할 때 `"blue"`는 다시 `RoutineColor.blue`가 되고, 카드는 이를 `Color.blue`로 표시합니다. 계산 프로퍼티 `color`는 자동 인코딩 대상에서 빠지므로, 모델에 저장할 값과 화면을 그릴 때 필요한 타입을 따로 설계할 수 있었습니다.

#### 2. 편집 화면에서 `_routine`과 `State(initialValue:)`로 원본과 초안 초기화하기

- **문제 상황** — 편집 창에는 기존 제목과 색상이 채워져 있어야 하고, 사용자가 값을 바꾸다가 취소하면 원래 루틴이 그대로 남아야 했습니다.
- **발생 원인** — `TextField`를 `$routine.title`에 직접 연결하면 입력할 때마다 부모 배열의 값이 바뀝니다. 이 상태에서 `dismiss()`를 호출하면 화면만 닫히므로 이미 바뀐 제목을 복구할 수 없습니다.
- **해결 방법** — 상세 화면은 `EditView(routine: $routine)`으로 바인딩을 전달합니다. 편집 화면은 다음과 같이 원본에 접근할 바인딩과 입력에 사용할 초안을 각각 초기화합니다.

  ```swift
  @Binding var routine: Routine
  @State private var draft: Routine

  init(routine: Binding<Routine>) {
      self._routine = routine
      self._draft = State(initialValue: routine.wrappedValue)
  }
  ```

  `self._routine`은 프로퍼티 래퍼의 저장 공간이며 타입은 `Binding<Routine>`입니다. 이곳에 매개변수로 받은 바인딩을 대입하면 부모의 루틴을 읽고 쓸 수 있습니다. `routine.wrappedValue`는 그 바인딩이 현재 가리키는 `Routine` 값입니다. `Routine`은 구조체이므로 이 값을 `State(initialValue:)`에 넘기면 초안은 독립된 값으로 출발합니다.

- **새롭게 이해한 내용** — 파란 루틴을 편집하며 주황색을 고르면 `$draft.routineColor`가 바뀌어 배지 미리보기가 주황색이 됩니다. 취소하면 원본은 파란색이고, 확인하면 `routine = draft`가 바인딩을 통해 부모 배열에 써서 목록 카드도 주황색이 됩니다. `initialValue`는 편집 상태가 처음 만들어질 때의 시작값입니다. 같은 편집 화면이 다시 그려져도 사용자가 입력하던 초안은 유지됩니다.

## 실행 방법

1. Xcode에서 `RoutineNote.xcodeproj`를 열고 `RoutineNote` 스킴과 iOS 27.2 이상 시뮬레이터 또는 기기를 선택합니다.
2. `⌘R`로 실행한 뒤 **+**를 눌러 루틴을 하나 등록합니다.
3. 카드를 열어 **Complete**를 누르고 목록으로 돌아가 카드의 횟수를 확인합니다. 앱을 다시 열면 같은 횟수가 표시됩니다.

## 실행 화면

iPhone 18 Pro · iOS 27.2 · 라이트 모드 · 9:41

| 첫 실행 · 빈 루틴 목록 | 루틴 추가 | 루틴 3개가 있는 목록 |
| :---: | :---: | :---: |
| <img src="./Screenshots/01-empty-list.png" alt="RoutineNote 제목과 새 루틴을 추가하는 더하기 버튼이 보이는 첫 화면" width="240"> | <img src="./Screenshots/02-new-routine.png" alt="Read Swift의 제목과 설명을 입력하고 파란 책 배지를 고른 화면" width="240"> | <img src="./Screenshots/03-routine-list.png" alt="Read Swift 2회, Evening Walk 5회, Practice Piano 4회가 표시된 목록" width="240"> |

| 상세 · 완료 2회에서 3회로 | 루틴 수정 | 삭제 확인 알림 |
| :---: | :---: | :---: |
| <img src="./Screenshots/04-completion-detail.png" alt="Complete를 한 번 눌러 Read Swift의 완료 횟수가 3으로 올라간 상세 화면" width="240"> | <img src="./Screenshots/05-edit-routine.png" alt="Edit Routine에서 주황색을 골라 책 배지에 미리 적용한 화면" width="240"> | <img src="./Screenshots/06-delete-alert.png" alt="Read Swift 상세 화면 위에 Delete Routine? 알림과 취소 및 삭제 버튼이 표시된 모습" width="240"> |

**Read Swift**의 완료 횟수는 목록에서 2회이고, **Complete**를 한 번 누른 상세 화면에서는 3회입니다. 수정 화면에서 주황색을 골랐다가 취소했기 때문에 삭제 확인 알림 뒤로는 기존 파란색이 보입니다.

## 향후 개선 방향

- [x] 잘못 기록한 완료 횟수를 한 번씩 되돌리기
- [x] 편집 중 배지 미리보기와 취소 동작 구현
- [ ] 제목이 비어 있거나 공백뿐일 때 확인 버튼을 비활성화해 저장 가능 여부 표시

---

[전체 학습 목차로 돌아가기](../README.md)
