# 🧹 disk-cleanup-tools

Hai script PowerShell giúp giải phóng ổ C trên Windows. Không cần cài thêm gì.
Two PowerShell scripts to free up drive C on Windows. Nothing to install.

![Windows](https://img.shields.io/badge/Windows-10%20%7C%2011-0078D6?logo=windows)
![PowerShell](https://img.shields.io/badge/PowerShell-5.1-5391FE?logo=powershell&logoColor=white)

**[Tiếng Việt](#tiếng-việt)** · **[English](#english)**

---

## Tiếng Việt

### Có gì trong này

| Script | Làm gì | Xóa kiểu gì |
|---|---|---|
| `clean-temp.ps1` | Dọn file tạm cũ hơn 3 ngày mà Windows và các trình cài đặt bỏ lại | Xóa hẳn, chỉ khi thêm `-Apply` |
| `find-junk.ps1` | Liệt kê file lớn, file trùng, file tải dở, file rỗng, shortcut hỏng để bạn chọn | Đưa vào Thùng rác |

### Chạy nhanh

Tải về: Bấm **Code** → **Download ZIP**, rồi giải nén. Mở thư mục vừa giải nén, bấm vào thanh địa chỉ, gõ `powershell` rồi nhấn Enter.

```powershell
# 1. Xem trước file tạm, chưa xóa gì
powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1

# 2. Xóa file tạm
powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1 -Apply

# 3. Chọn file nên xóa
powershell -ExecutionPolicy Bypass -File .\find-junk.ps1
```

> [!WARNING]
> Lệnh có `-Apply` xóa hẳn, không qua Thùng rác. Hãy đóng các trình cài đặt trước khi chạy.

### Hướng dẫn chi tiết

<details>
<summary><b>Bước 1. Xem dung lượng trống</b></summary>

Ghi lại con số này để so sánh lúc cuối:

```powershell
"{0:N1} GB free" -f ((Get-PSDrive C).Free / 1GB)
```
</details>

<details>
<summary><b>Bước 2. Dọn file tạm</b></summary>

Chạy lệnh xem trước. Mỗi dòng là một mục trong thư mục Temp, dòng cuối là tổng dung lượng dọn được:

```text
 1,328.4 MB  hqkg2zgw
 6,926.4 MB  rmykpqvc
Would delete: 8.61 GB
```

Nếu thấy ổn, chạy lại với `-Apply`. File đang được dùng sẽ được bỏ qua kèm một dòng `WARNING`.
</details>

<details>
<summary><b>Bước 3. Chọn file nên xóa</b></summary>

Script quét Downloads, Desktop, Documents, Videos, Pictures, Music rồi mở một bảng. Cột **Reason** cho biết vì sao file có mặt:

| Reason | Nghĩa |
|---|---|
| `Large` | Từ 300 MB trở lên. Chỉ là file lớn, chưa chắc là rác |
| `Duplicate of ...` | Bản trùng của file ghi sau chữ "of". Bản gốc không bị liệt kê |
| `Partial download or dump` | File tải dở hoặc file ghi lỗi của phần mềm |
| `Empty file` | Tài liệu, ảnh, video, file nén có dung lượng 0 byte |
| `Broken shortcut` | Shortcut trên Desktop trỏ tới phần mềm đã gỡ |

Giữ Ctrl để chọn nhiều dòng, bấm **OK** để bỏ vào Thùng rác, hoặc **Cancel** để thoát. Windows sẽ hỏi lại từng file.

> [!TIP]
> Lần đầu, hãy thử với một shortcut hỏng để quen cách làm.
</details>

<details>
<summary><b>Bước 4. Dọn Thùng rác và kiểm tra</b></summary>

Bấm chuột phải vào Thùng rác trên Desktop, chọn **Empty Recycle Bin**. Chạy lại lệnh ở bước 1 để xem đã trống thêm bao nhiêu.
</details>

### Lưu ý

- Nếu Windows báo file quá lớn và sẽ bị xóa hẳn, hãy bấm **No** khi còn phân vân.
- Script bỏ qua thư mục `.git` và file OneDrive chưa tải về máy.
- Script không phát hiện được file hỏng nội dung, ví dụ video không mở được.
- Nếu bảng không hiện ra, có thể bạn đang dùng PowerShell 7. Hãy gõ đúng lệnh `powershell`.

### Vẫn đầy?

- Chuyển file lớn còn cần sang ổ khác.
- Xóa ảnh, video cũ của Zalo trong phần cài đặt của Zalo.
- Gỡ phần mềm không dùng trong **Settings → Apps**.

---

## English

### What's inside

| Script | What it does | How it deletes |
|---|---|---|
| `clean-temp.ps1` | Cleans temp files older than 3 days left by Windows and installers | Permanently, only with `-Apply` |
| `find-junk.ps1` | Lists large, duplicate, partial, empty files and broken shortcuts for you to pick | Sends to the Recycle Bin |

### Quick start

Download: Click **Code** → **Download ZIP** and extract it. Open the extracted folder, click the address bar, type `powershell` and press Enter.

```powershell
# 1. Preview temp files, deletes nothing
powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1

# 2. Delete temp files
powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1 -Apply

# 3. Pick files to delete
powershell -ExecutionPolicy Bypass -File .\find-junk.ps1
```

> [!WARNING]
> `-Apply` deletes for good, not to the Recycle Bin. Close any installer before running it.

### Step by step

<details>
<summary><b>Step 1. Check free space</b></summary>

Note this number to compare at the end:

```powershell
"{0:N1} GB free" -f ((Get-PSDrive C).Free / 1GB)
```
</details>

<details>
<summary><b>Step 2. Clean temp files</b></summary>

Run the preview. Each line is one item in your Temp folder, the last line is the total you can free:

```text
 1,328.4 MB  hqkg2zgw
 6,926.4 MB  rmykpqvc
Would delete: 8.61 GB
```

If it looks fine, run again with `-Apply`. Files in use are skipped with a `WARNING` line.
</details>

<details>
<summary><b>Step 3. Pick files to delete</b></summary>

The script scans Downloads, Desktop, Documents, Videos, Pictures and Music, then opens a table. The **Reason** column says why a file is listed:

| Reason | Meaning |
|---|---|
| `Large` | 300 MB or more. Big, not necessarily junk |
| `Duplicate of ...` | A copy of the file named after "of". The original is never listed |
| `Partial download or dump` | An unfinished download or a program's crash dump |
| `Empty file` | A document, image, video or archive of 0 bytes |
| `Broken shortcut` | A Desktop shortcut to a program that was removed |

Hold Ctrl to select several rows, click **OK** to send them to the Recycle Bin, or **Cancel** to leave. Windows asks again for each file.

> [!TIP]
> The first time, try with a broken shortcut to get used to it.
</details>

<details>
<summary><b>Step 4. Empty the Recycle Bin and check</b></summary>

Right-click the Recycle Bin on the Desktop and choose **Empty Recycle Bin**. Run the step 1 command again to see how much you freed.
</details>

### Notes

- If Windows says a file is too big and will be deleted for good, click **No** when unsure.
- The script skips `.git` folders and OneDrive files that are not downloaded.
- It cannot spot files with damaged content, such as a video that will not play.
- If no table opens, you may be in PowerShell 7. Use the `powershell` command exactly as shown.

### Still full?

- Move big files you still need to another drive.
- Clear old Zalo photos and videos from Zalo's settings.
- Uninstall programs you no longer use in **Settings → Apps**.
