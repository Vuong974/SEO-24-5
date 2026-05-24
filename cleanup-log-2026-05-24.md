# Cleanup Log 2026-05-24

Dot don dep nay chi di chuyen va gom nhom file. Khong xoa file du lieu.

## Thu muc da tao

- `backups/excel/`
- `scripts/reports/`
- `scripts/wordpress/`
- `scripts/google-sheets/`
- `scripts/utilities/`
- `workflows/google-sheets/`
- `workflows/wordpress/`
- `workflows/content/`
- `workflows/seo/`
- `data/raw/gsc/`
- `data/raw/sitemap/`
- `data/processed/gsc/`
- `data/processed/keywords/`
- `data/processed/pages/`
- `reports/2026-05-22/`
- `reports/2026-05-23/`
- `reports/2026-05-21/`

## Nhom file da di chuyen

- File backup Excel co `backup` hoac `backup-before` trong ten: chuyen vao `backups/excel/`.
- File bao cao tu khoa va tong hop ngay 2026-05-23: chuyen vao `reports/2026-05-23/`.
- File sitemap CSV va script sitemap tu wrapper root: chuyen vao `data/raw/sitemap/` va `scripts/utilities/`.
- File GSC/split/analysis CSV va XLSX tu wrapper root: chuyen vao `data/processed/gsc/`.
- File tu khoa/page classification dang la nguon: chuyen vao `data/raw/gsc/`.
- File tu khoa/page classification da xu ly: chuyen vao `data/processed/keywords/`.
- Script Python o root project: chuyen vao `scripts/reports/`, `scripts/wordpress/`, hoac `scripts/utilities/`.
- Apps Script Google Sheets: chuyen vao `scripts/google-sheets/`.
- Tai lieu workflow Markdown: chuyen vao `workflows/google-sheets/`, `workflows/wordpress/`, hoac `workflows/content/`.
- File bao cao nam truc tiep trong `reports/` co timestamp 20260521/20260522: chuyen vao `reports/2026-05-21/` va `reports/2026-05-22/`.

## Trang thai sau don dep

- Wrapper root `D:\SEO-21-5-main` chi con `.claude/` va project chinh `SEO-21-5-main/`.
- Root project chinh chi con file cau hinh/tai lieu cap cao: `.gitignore`, `README.md`, `requirements.txt`, va cac thu muc chuc nang.
- Thu muc `reports` rong o wrapper root da duoc xoa sau khi 2 file Excel con lai duoc chuyen vao `reports/2026-05-23/`.

## Viec can kiem tra tiep

- Kiem tra cac script trong `scripts/` vi mot so duong dan input/output co the van dang gia dinh file nam o root.
- Neu dua vao Git, can quyet dinh file nao se track va file nao se ignore trong `reports/`, `data/raw/`, va `backups/`.

## Xoa file trung gian theo yeu cau

Da xoa cac muc sau trong dot xoa sau cleanup:

- `reports/2026-05-18/debug/`
- `reports/2026-05-19/website-proofreader-test/`
- `reports/2026-05-19/service-template/compare-render/`
- Tat ca file `*.backup*.xlsx` trong `backups/excel/`
- `reports/2026-05-22/*formula*`
- `reports/2026-05-22/*tat-ca-nguon-20260522-171225*`
- `reports/2026-05-23/BaoCao_BienDong_TuKhoa_T4_T5.xlsx`
- `reports/2026-05-23/BaoCao_Full_T4_T5.xlsx`
- `reports/2026-05-23/BaoCao_T4_vs_T5.xlsx`

Tong cong da xoa 22 muc.
