# OpenSpec 工作流程範本

這個 repository 是一個可重複使用的起始範本，用來在新專案中導入 `OpenSpec + Codex + BDD/TDD` 的開發流程。它的定位是流程模板，不是已完成的應用程式。

## 目錄用途

- `src/`：應用程式原始碼
- `tests/`：自動化測試
- `docs/`：補充文件與流程模板
- `openspec/`：規格、變更、封存記錄
- `.codex/skills/`：Codex 使用的 OpenSpec 技能
- `Makefile`：統一的命令入口

## 這個模板的用途

你可以用這個模板來標準化：

- OpenSpec 變更管理流程
- Codex 協作規則
- 以 BDD/TDD 為核心的開發順序
- 不同專案共用的 `make` 指令入口

## 適合 / 不適合

這個模板適合想要明確管理需求變更、先定義行為再實作，並希望在多個 repo 之間維持一致工作流程的個人或團隊。

它不是現成的應用程式骨架，也不包含特定語言的執行環境、套件管理器或正式建置流程。

## 建議工作方式

1. 先在 `openspec/changes/` 建立或更新 change。
2. 使用 `openspec validate <change-id>` 驗證內容。
3. 依照規格在 `src/` 與 `tests/` 內實作。
4. 完成後執行 `openspec archive <change-id> --yes` 封存變更。

## 流程總覽

```mermaid
flowchart TD
    A[開始一個功能或修改] --> B[建立或更新 OpenSpec change]
    B --> C[撰寫 proposal、spec、tasks]
    C --> D[將 scenarios 對映為測試]
    D --> E[先寫 failing tests]
    E --> F[實作最小可行程式碼]
    F --> G[執行驗證]
    G --> H[封存完成的 change]
```

## 常用指令

- `make spec-list`：列出目前的 OpenSpec changes
- `make spec-show CHANGE=<change-id>`：查看指定 change
- `make spec-validate CHANGE=<change-id>`：驗證指定 change
- `make spec-status CHANGE=<change-id>`：查看 artifact 狀態
- `make spec-archive CHANGE=<change-id>`：封存已完成的 change
- `make verify`：執行專案驗證入口

## 複製到其他專案時

1. 將這份模板的結構帶入新專案。
2. 如果目標 repo 尚未初始化 OpenSpec，執行：

```bash
openspec init --tools codex
```

3. 保留以下檔案：
   - `AGENTS.md`
   - `Makefile`
   - `TEMPLATE_SETUP.md`
   - `docs/openspec-bdd-tdd-template.md`
4. 將 `Makefile` 內的 `test`、`lint`、`fmt` placeholder 改成實際專案指令。
5. 從 OpenSpec change 開始每一項功能開發，而不是直接修改程式碼。

## 補充文件

- `AGENTS.md`：協作與貢獻規則
- `TEMPLATE_SETUP.md`：如何將模板套用到新專案
- `docs/openspec-bdd-tdd-template.md`：OpenSpec + BDD/TDD 流程模板
- `docs/commit-strategy.md`：搭配 OpenSpec 的 commit 訊息策略
- `docs/git-branch-strategy.md`：和 OpenSpec change 對齊的 Git 分支策略
- `docs/how-to-split-spec-into-tasks.md`：將 spec 拆成可執行 tasks 的實用指南
- `docs/when-to-create-a-spec.md`：判斷何時需要建立 OpenSpec change 的指南
- `docs/template-checklist.md`：模板檢查清單
