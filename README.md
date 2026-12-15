# 내 블러셔 컬러맵 배포 가이드 (약 15분)

정적 사이트(index.html 등)와 Supabase(로그인 + 사용자별 저장)로 구성돼요. 서버 코드는 없어요.

## 1. Supabase 프로젝트 만들기
1. https://supabase.com 에서 가입하고 **New project**를 만들어요(무료 플랜).
2. 왼쪽 **SQL Editor**에서 `supabase-schema.sql` 내용을 붙여 넣고 **Run**해요.
   - 사용자마다 자기 행만 읽고 쓰도록 막는 규칙이 함께 만들어져요.
3. **Project Settings > API**에서 `Project URL`과 `anon public` 키를 복사해 `config.js`에 붙여 넣어요.

## 2. 로그인 설정
- **Authentication > Providers > Email**이 켜져 있는지 확인해요.
- 가입할 때 인증 메일을 받게 하려면 **Confirm email**을 켜 두고, 개인용이라 생략하려면 꺼요.
- 배포 주소가 정해지면 **Authentication > URL Configuration**의 `Site URL`과 `Redirect URLs`에 그 주소를 넣어요(인증·비밀번호 재설정 메일 링크가 이 주소로 돌아와요).
- 기본 메일 발송은 시간당 개수 제한이 있어요. 사용자가 늘면 **Authentication > SMTP**에 자체 메일 서비스를 연결해요.

## 3. 올리기 (둘 중 하나)
- **Netlify:** https://app.netlify.com/drop 에 이 폴더를 통째로 끌어다 놓으면 끝나요.
- **Vercel / Cloudflare Pages / GitHub Pages:** 이 폴더를 저장소로 올리고 빌드 명령 없이 정적 사이트로 연결해요.

올라간 주소를 2번의 Site URL에 넣으면 완료예요.

## 4. 폰에 앱처럼 설치
- **iPhone(Safari):** 공유 버튼 > 홈 화면에 추가
- **Android(Chrome):** 메뉴 > 앱 설치 / 홈 화면에 추가

## 참고
- `config.js`가 비어 있으면 로그인 없이 그 브라우저에만 저장되는 모드로 열려요(로컬 테스트용).
- 사진은 192px로 줄여 행에 함께 저장돼요. 무료 DB 500MB면 수천 장은 충분해요.
- 내 데이터 백업: Supabase **Table Editor > blushers > Export CSV**.
