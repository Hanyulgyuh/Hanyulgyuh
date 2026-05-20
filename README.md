# Infinite Voxel Tower RPG (Godot 4)

3D 복셀 스타일 무한 타워 RPG의 1차 구현(핵심 전투 루프)입니다.

## 현재 구현 범위 (1차)
1. 이동 시스템
2. 몬스터 AI
3. HP 시스템
4. 데미지 시스템
5. 인벤토리 (64칸)
6. 장비 장착
7. 층 이동 및 저장
8. 보스 스폰(5층마다)
9. 융합 시스템(해금/조합 기록)
10. 모루 강화(최대 6성)
11. 초월 시스템(100레벨 이후)

## 구조
- `scripts/core`: 전역 데이터, 세이브, 이벤트 버스
- `scripts/player`: 플레이어 제어/스탯
- `scripts/combat`: 체력/데미지/전투 루프
- `scripts/ai`: 몬스터 AI
- `scripts/inventory`: 인벤토리/장비
- `scripts/tower`: 타워 및 층 진행
- `scripts/systems`: 융합/강화/초월
- `scripts/ui`: UI 조립용 컨트롤

## 다음 단계
- 실제 복셀 메시/맵 제너레이터 연결
- 애니메이션/이펙트/사운드
- 드랍 룰 고도화
