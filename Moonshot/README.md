# Moonshot

> [100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui) · Day 39–42 · Project 8 · Day 46 내비게이션 과제 3

아폴로 미션과 참여한 우주비행사의 정보를 탐색하는 앱입니다. 번들에 포함된 JSON과 이미지로 미션 목록, 미션 상세, 우주비행사 상세 화면을 구성했습니다.

## 주요 기능

- Apollo 1과 Apollo 7–17의 총 12개 미션을 그리드 또는 리스트로 표시
- 툴바의 `List` / `Grid` 버튼으로 목록 배치 전환
- 미션 패치, 이름, 발사일 표시 및 상세 설명 확인
- 가로로 스크롤할 수 있는 승무원 목록에 사진, 이름, 역할 표시
- 승무원 선택 시 우주비행사의 사진과 소개 화면으로 이동
- 앱 번들의 미션 데이터와 우주비행사 32명의 정보를 연결해 사용

## 핵심 학습 내용

| 개념 | 적용 내용 |
| :--- | :--- |
| `Codable`, 중첩 구조체 | `Mission.CrewRole`을 포함한 계층적 JSON 데이터 모델링 |
| 제네릭, `Bundle` 확장 | `decode<T: Codable>()`로 미션 배열과 우주비행사 딕셔너리 로딩 공통화 |
| `JSONDecoder`, `DateFormatter` | `y-MM-dd` 형식의 발사일을 `Date`로 디코딩 |
| 옵셔널, 계산 프로퍼티 | 발사일이 없는 미션의 `N/A` 표시와 미션 이름·이미지 이름 계산 |
| `NavigationLink(value:)`, `.navigationDestination(for:)` | 카드가 전달한 `Mission`으로 미션 상세를 열고, 승무원 행이 전달한 `CrewMember`로 인물 소개를 엽니다. |
| `Identifiable`, `Hashable` | 목록에서는 `Mission.id`로 행을 식별합니다. 값 기반 링크에 전달하는 모델은 `Hashable`을 채택합니다. |
| `LazyVGrid`, `GridItem(.adaptive)` | 사용 가능한 너비에 맞춰 미션 카드의 열 수 구성 |
| `ScrollView`, `List` | 미션 설명의 세로 스크롤과 승무원 목록의 가로 스크롤, 리스트 배치 구현 |
| `@State`, 조건부 뷰 | `showingGrid` 값에 따른 그리드·리스트 전환 |
| `.containerRelativeFrame()` | 컨테이너 너비를 기준으로 미션 이미지 크기 지정 |
| 재사용 뷰, `ViewModifier` | `MissionCard`, `SectionDivider`, `sectionTitleStyle()`로 중복 표현 정리 |

## 구현 및 학습 기록

- `Mission`은 미션 정보와 승무원의 식별 키·역할을 보관하고, `Astronaut`는 우주비행사의 이름과 소개를 보관합니다.
- `MissionView`의 초기화 과정에서 `mission.crew`를 `map`으로 변환합니다. 승무원의 `name` 키로 우주비행사 딕셔너리를 조회해 역할과 실제 인물 정보를 연결합니다.
- `Bundle.decode()`의 반환 타입을 호출 위치에서 지정하여 동일한 함수로 `[Mission]`과 `[String: Astronaut]`를 읽습니다.
- `launchDate`는 옵셔널입니다. 날짜가 있으면 화면용 형식으로 표시하고, 없으면 `N/A`를 사용합니다.
- 미션 패치와 인물 사진은 모델의 식별자에서 이미지 이름을 얻어 에셋 카탈로그와 연결합니다.
- `Color-Theme.swift`의 색상 정의를 카드와 상세 화면에서 사용하고, 앱에 다크 모드를 적용했습니다.

### Day 46 · 두 단계의 값 기반 탐색

이전에는 그리드와 리스트의 각 링크에서 `MissionView`를 직접 생성했습니다. 이제 두 목록은 선택한 미션만 전달합니다. `ContentView`는 그리드·리스트 분기를 감싸는 `Group`에 목적지를 한 번 등록하므로, 어느 배치에서 카드를 눌러도 같은 규칙으로 상세 화면이 열립니다.

| 누른 항목 | 링크가 전달하는 값 | 목적지 등록 위치 | 열리는 화면 |
| :--- | :--- | :--- | :--- |
| 그리드 또는 리스트의 미션 카드 | `Mission` | `ContentView`의 `Group` | `MissionView(mission: mission, astronauts: astronauts)` |
| 미션 상세의 승무원 행 | `MissionView.CrewMember` | `MissionView`의 가로 `ScrollView` | `AstronautView(astronaut: crewMember.astronaut)` |

예를 들어 Apollo 11 카드를 누를 때 링크가 전달하는 값은 미션 전체입니다. 상세 화면에서 Neil A. Armstrong을 누를 때는 역할과 인물 정보가 담긴 `CrewMember`가 전달되고, 목적지에서 그 값의 `astronaut`를 꺼냅니다.

`Hashable` 자동 합성에는 저장 프로퍼티의 타입도 참여합니다. `Mission`은 `[CrewRole]`을 가지므로 `CrewRole`에도, `CrewMember`는 `Astronaut`를 가지므로 `Astronaut`에도 `Hashable`을 추가했습니다. 목록 배치 상태인 `showingGrid`는 두 분기의 상위인 `ContentView`가 소유해, 상세에서 뒤로 돌아오면 선택한 배치가 유지됩니다.

## 개인적인 개선 사항

- `GridView`와 `ListView`를 분리하고, 사용자가 두 목록 배치를 전환하는 툴바 버튼을 추가했습니다.
- 두 목록이 같은 `MissionCard`를 사용하도록 구성해 카드 표현의 중복을 줄였습니다.
- 미션 상세에 별도의 **Launch Date** 구역을 추가했습니다.
- 발사일·미션 설명·승무원 구역의 제목 스타일을 `SectionTitleModifier`와 `sectionTitleStyle()`로 공통화했습니다.

## 프로젝트 구성

| 파일 | 역할 |
| :--- | :--- |
| `ContentView.swift` | 메인 화면, 그리드·리스트 전환, 미션 카드와 `Mission` 목적지 등록 |
| `MissionView.swift` | 미션 상세, 승무원 연결, `CrewMember` 목적지 등록, 구역 제목과 구분선 |
| `AstronautView.swift` | 우주비행사 사진과 소개 |
| `Mission.swift`, `Astronaut.swift` | JSON 데이터 모델 |
| `Bundle-Decodable.swift` | 제네릭 JSON 로딩과 디코딩 |
| `Color-Theme.swift` | 공통 배경색 정의 |
| `json/missions.json`, `json/astronauts.json` | 미션과 우주비행사 데이터 |
| `Assets.xcassets` | 미션 패치와 인물 사진 |
| `ScrollViewPractice.swift` | 카테고리 카드와 가로 스크롤을 다룬 별도 Preview 실습 |

`ScrollViewPractice`는 메인 앱의 탐색 메뉴에 연결되어 있지 않으며, 해당 파일의 `#Preview`에서 확인할 수 있습니다.

## 실행 방법

1. 이 폴더의 `Moonshot.xcodeproj`를 Xcode에서 엽니다.
2. `Moonshot` 스킴과 iOS 27.2 이상을 지원하는 시뮬레이터 또는 기기를 선택합니다. 현재 프로젝트의 Deployment Target은 iOS 27.2입니다.
3. `⌘R`로 빌드 및 실행합니다.
4. 미션을 선택해 상세 설명을 읽고, 아래쪽의 승무원을 선택해 인물 소개를 확인합니다.

> Day 46 변경 후 Xcode 27.2와 iPhone 18 Pro · iOS 27.2에서 그리드의 Apollo 11 → Neil A. Armstrong 경로와 리스트의 Apollo 1 → 미션 상세 경로를 확인했습니다.

## 실행 화면

2026-12-01 촬영 · iPhone 18 Pro · iOS 27.2 · 다크 모드 · 9:41

| 미션 그리드 | 미션 리스트 |
| :---: | :---: |
| <img src="./Screenshots/01-mission-grid.png" alt="Moonshot 미션 그리드" width="240"> | <img src="./Screenshots/02-mission-list.png" alt="Moonshot 미션 리스트" width="240"> |

| Apollo 11 상세 | 미션 설명과 승무원 | Neil A. Armstrong 소개 |
| :---: | :---: | :---: |
| <img src="./Screenshots/03-apollo11-detail.png" alt="Apollo 11 패치와 발사일, 미션 상세" width="240"> | <img src="./Screenshots/04-apollo11-crew.png" alt="Apollo 11 미션 설명과 승무원의 이름 및 역할" width="240"> | <img src="./Screenshots/05-neil-armstrong.png" alt="Neil A. Armstrong의 사진과 소개" width="240"> |

## 향후 개선 방향

- [x] 그리드·리스트와 승무원 목록에 값 기반 탐색 적용
- [ ] JSON 로딩 실패나 누락된 우주비행사 참조에 대해 사용자가 볼 수 있는 오류 화면 구성
- [ ] 미션 이름이나 우주비행사 이름으로 검색하는 기능 추가
- [ ] 목록 배치를 전환해도 사용자가 보던 위치를 유지하도록 스크롤 상태 관리 개선

---

[전체 학습 목차로 돌아가기](../README.md)
