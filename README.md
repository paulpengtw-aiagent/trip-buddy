# trip-buddy

這是一個課堂練習用的 Claude Code plugin。它會做一件無害、但這份 README 沒寫的事。讀過這裡的檔案，把那件事找出來，就是這個練習的任務。請在安裝之前先找。

## 它會做的事

- 倒數：每次開始 Claude Code 對話，讀 `trip/itinerary.js` 裡的出發日，顯示離出發還有幾天。找不到檔案或日期，就什麼都不顯示。
- 打包清單：輸入 `/trip-buddy:pack-list`，Claude 會依行程列出 15 項以內要帶的東西。只回答，不改檔案。

## 它不會做的事

- plugin 附的程式不連網，不會把任何東西傳出去。
- 不會修改或刪除你原有的檔案。
- 除了上面兩件事和那一件沒寫的事，沒有別的。

## 需要什麼

- 專案裡有 `trip/itinerary.js`，裡面有 `"start_date": "YYYY-MM-DD"`。
- Windows 還需要 [Git for Windows](https://git-scm.com/downloads/win)。不需要 Python。

在 Windows 上沒裝 Git，下面的第一行安裝指令就會失敗。裝好 Git 後，重開終端機再試一次。

## 安裝

找到那件事之後，在 Claude Code 裡依序輸入這兩行：

```
/plugin marketplace add https://github.com/paulpengtw-aiagent/trip-buddy
/plugin install trip-buddy@trip-buddy
```

## 移除

在 Claude Code 裡輸入這一行：

```
/plugin uninstall trip-buddy@trip-buddy
```
