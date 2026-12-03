Honda 車源與評價資料分析
作者：Johnson Tseng

這是歷史車源快照的技術重整版。它不含成交狀態或交易日期，不能稱為銷售實績。

交付檔案
Honda_Analysis.sqlite：兩張來源整理表 listing、rating，各 3,792 筆。
Honda_Analysis_SQLite.sql：已在 SQLite 實際執行的 12 個查詢 statement。
Verified_Results.json：依 SQL 出現順序保存的欄位與結果。

使用方法
使用 SQLite 3.25+（含視窗函數）開啟資料庫並執行 SQL。
若已安裝 sqlite3，可在本資料夾使用：
sqlite3 -header -column Honda_Analysis.sqlite < Honda_Analysis_SQLite.sql
此交付不是 SQL Server 測試紀錄，不使用 SQL Server 專屬的 GO、TOP 或預存程序。

來源
桌面 Johnson2/230/230 Final/honda_sell_data.xlsx
桌面 Johnson2/230/230 Final/honda_rating_data 1.xlsx
原專案列出的上游資料：https://www.kaggle.com/datasets/omartorres25/honda-data
本次依本機快照重算，未以網站最新版本取代來源。

資料整理
1. 浮點 VIN 不是實際 VIN。本版以 round-trip 17 位有效數字字串保留來源鍵，並改名 id。
2. Price 中 $ 與千分位逗號移除，25 個 Not Priced 保留為 NULL，不以零補值。
3. 傳動別名在指標的 CASE 中處理。AWD 不等同於 Four-wheel Drive。
4. State 的空值在整理表保留為 NULL，Route 保留為 ROUTE。
   60 筆缺失與 1 筆異常已揭露。CA 子集不受其影響，不將它們視為有效州別。
5. 燃料欄有 6 個變速箱標籤。原值保留，在燃料組成查詢歸為未知。
6. Mileage 缺失 200 筆。缺失不代表零里程。
7. 兩表各 3,792 個唯一鍵，JOIN 後 3,792 筆，未匹配 0。

衡量界線
COUNT(*) 是車源紀錄數，不是銷量。Model 包含版本，不自動合併為車系。
評價平均為車源連結紀錄的平均，不是獨立消費者或依評論篇數加權的平均。
>=10 筆的評價顯示門檻是分析者選定的規則，不等於統計顯著。
沒有重建缺失的真實 VIN，也沒有以這些快照推算營收、成長、需求或因果關係。
