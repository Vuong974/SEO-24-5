# SEO KNA Workspace

Workspace nay chua script, workflow va cac bao cao xu ly SEO/WordPress cho knacert.com.vn.

## Cau truc

- `bai-viet-kna/`: skill va huong dan format bai viet KNA.
- `classify-seo-keywords/`: cong cu/du lieu phan loai tu khoa.
- `data/raw/`: file nguon chua xu ly, gom GSC va sitemap.
- `data/processed/`: file da tach, phan tich, phan loai hoac lam sach.
- `backups/excel/`: backup Excel truoc khi sua du lieu.
- `scripts/`: script van hanh, chia theo nhom `reports/`, `wordpress/`, `google-sheets/`, `utilities/`.
- `workflows/`: tai lieu workflow, chia theo nhom `google-sheets/`, `wordpress/`, `content/`, `seo/`.
- `templates/`: template Excel dung cho workflow.
- `reports/2026-05-18/`: toan bo file scan, result, verify va backup phat sinh trong ngay 2026-05-18.
  - `wordpress/service/`: cac bao cao va backup lien quan service pages.
  - `wordpress/cta/`: scan/xoa CTA va promo blocks.
  - `wordpress/phone-email/`: scan/xoa/thay so dien thoai va email.
  - `wordpress/tai-day/`: bao cao va backup xoa link "Tai day".
  - `debug/brc-toc/`: file HTML/CSS/JS debug loi muc luc trang BRC.
  - `debug/assets/`: asset JS tai ve khi debug.
- `reports/2026-05-21/`: log xu ly WordPress/service phat sinh ngay 2026-05-21.
- `reports/2026-05-22/`: bao cao so sanh T4/T5, tong quan bien dong tu khoa va page classification ngay 2026-05-22.
- `reports/2026-05-23/`: bao cao Excel/Markdown va output tong hop tu dot xu ly ngay 2026-05-23.

## File chinh

- `scripts/wordpress/post_to_wordpress.py`: dang/cap nhat bai WordPress.
- `scripts/reports/create_report.py`: tao bao cao tu du lieu GSC/Excel.
- `scripts/reports/create_report_t4_t5.py`: tao bao cao so sanh T4/T5.
- `scripts/reports/add_nhan_xet.py` va `scripts/reports/nhan_xet_thang5.py`: bo sung nhan xet vao bao cao.
- `scripts/google-sheets/google-sheet-wordpress-autopost.gs`: Apps Script tu dong dang bai tu Google Sheet.
- `workflows/**/*.md`: tai lieu workflow van hanh.

## Luu y

- Backup WordPress truoc khi xoa/sua noi dung nam trong `reports/2026-05-18/wordpress/**`.
- File `reports/2026-05-18/move-log.csv` ghi lai cac file da duoc chuyen vao cau truc moi.
- File `cleanup-log-2026-05-24.md` ghi lai dot don dep workspace ngay 2026-05-24.
