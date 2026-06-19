# GitHub 배포 방법

## 가장 쉬운 방법: GitHub 웹 업로드

1. GitHub에서 새 repository를 만듭니다.
   - Repository name: `china-political-elites-db`
   - Public 권장
2. 이 폴더 안의 파일을 업로드합니다.
   - `index.html`
   - `central_committee_db.json`
   - `.nojekyll`
   - `README.md`
3. Repository의 `Settings` → `Pages`로 갑니다.
4. `Build and deployment`에서:
   - Source: `Deploy from a branch`
   - Branch: `main`
   - Folder: `/root`
5. 저장 후 몇 분 기다리면 아래 주소에서 열립니다.

```text
https://jeonghokimskku.github.io/china-political-elites-db/
```

## Git이 설치된 환경에서 명령어로 배포

```powershell
cd path\to\github-pages
git init
git branch -M main
git add .
git commit -m "Initial GitHub Pages site"
git remote add origin https://github.com/JeonghoKimSKKU/china-political-elites-db.git
git push -u origin main
```

그 다음 GitHub `Settings` → `Pages`에서 `main` branch의 `/root`를 선택하면 됩니다.
