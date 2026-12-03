# Johnson Tseng · Market & Data Insights

[瀏覽作品集網站](https://Johnson-1998-707.github.io/johnson-portfolio/) · [完整作品集 PDF](downloads/Johnson_Tseng_Portfolio.pdf) · [下載作品包](downloads/Johnson_Tseng_Portfolio_Package.zip)

曾譯賢 Johnson Tseng 的個人作品集。從市場問題出發，以可追溯的資料、分析與簡報支持決策。

![等軸測市場與資料研究概念模型](assets/hero.svg)

| 作品 | 問題與方法 | 展示的能力 |
| --- | --- | --- |
| [北美市場開發與展會洞察](downloads/01_US_Market_Insights.pdf) | 以展會與拜訪觀察，整理市場訊號、潛客分級與切入條件 | 市場洞察、商務判斷、策略溝通 |
| [天然與培育鑽石價格分析](downloads/02_Diamond_Pricing_Analysis.pdf) | 控制比較條件，結合群組均價、簡單回歸、變異係數與樣本平均區間 | 資料整理、視覺化、統計解讀 |
| [工業檢測市場機會研究](downloads/03_Industrial_Market_Research.pdf) | 以公開來源重建應用、方案與導入條件比較 | 多來源研究、證據追溯、機會判斷 |
| [Honda SQL 技術補充](downloads/04_Honda_SQL_Technical.pdf) | 驗證資料粒度、關聯唯一性、分母與欄位定義 | SQLite、CTE、JOIN、視窗函數、資料品質 |

三個主要案例與 Honda 技術補充，資料研究、分析及簡報均由 Johnson Tseng 個人負責（依本人確認）。網站另提供原生可編輯 PowerPoint 與可重現的 [SQL](downloads/Honda_SQL/Honda_Analysis_SQLite.sql)、[SQLite 資料庫](downloads/Honda_SQL/Honda_Analysis.sqlite)、[驗證結果](downloads/Honda_SQL/Verified_Results.json)。

## 方法與解讀範圍

- 北美案例的訊號、分級與開發期來自當次觀察及判斷，未以成交或營收驗證。
- 鑽石案例為歷史樣本，來源幣別與採集年份未完整記錄。序位編碼回歸呈現關聯，不能證明因果或預測未來價格。
- 工業研究以公開來源重建，不含原機構的識別、內部數據、客戶資訊或商務構想；分析推論不代表來源機構的原文結論。
- Honda 是車源快照，沒有成交狀態與時間。3,792 筆車源的 AWD 占比為 48.81%，不代表整體市場或銷量。
- 等軸測模型為概念圖，不代表實際數位孿生或仿真結果。PDF 為閱讀預覽；文字、圖表與表格編輯請使用 PPTX。

## 網站

無第三方前端依賴的 HTML / CSS / JavaScript，支援手機版、日／夜模式、鍵盤導覽、減少動態效果，以及天然／培育鑽石資料切換。

GitHub Pages 設定：`main` 分支、`/ (root)`，由內建 Pages 流程發布。所有資源採相對路徑，可放在專案子路徑。

本機預覽：在此目錄執行 `python3 -m http.server 8765`，開啟 `http://localhost:8765`。

## 公開來源

[NEDO](https://www.nedo.go.jp/english/news/AA5en_100466.html) · [ROSEN](https://www.rosen-group.com/en/expertise/experience-center/case-studies/risk-based-inspection-in-right-timing) · [IEA](https://www.iea.org/reports/electricity-grids-and-secure-energy-transitions) · [SGS](https://www.sgs.com/en-ca/services/corrosion-under-insulation-services)

所有分析、研究框架及簡報為個人作品；第三方名稱與公開來源保留各自權利。未授予第三方素材的再利用權利。
