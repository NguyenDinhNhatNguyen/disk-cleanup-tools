# disk-cleanup-tools

Hai script giúp dọn ổ C trên Windows. Không cần cài thêm gì.
Two scripts to free up drive C on Windows. Nothing to install.

[Tiếng Việt](#tiếng-việt) | [English](#english)

## Tiếng Việt

### Hai script này làm gì

- `clean-temp.ps1`: Xóa file tạm cũ hơn 3 ngày, do Windows và các trình cài đặt bỏ lại. Script cũng xóa bộ nhớ đệm của Chrome khi Chrome đang tắt. Mật khẩu, bookmark và lịch sử không bị ảnh hưởng.
- `find-junk.ps1`: Liệt kê file lớn, file trùng, file tải dở, file rỗng và shortcut hỏng. Bạn chọn file nào thì file đó vào Thùng rác.

### Cách dùng

1. Bấm nút **Code**, chọn **Download ZIP**, rồi giải nén.
2. Mở thư mục vừa giải nén. Bấm vào thanh địa chỉ, gõ `powershell` rồi nhấn Enter.
3. Xem trước file tạm. Lệnh này chưa xóa gì:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1
   ```

   Dòng cuối cho biết dọn được bao nhiêu, ví dụ `Would delete: 8.61 GB`.

4. Đóng Chrome và các trình cài đặt đang mở, rồi xóa file tạm:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1 -Apply
   ```

   **Lưu ý:** Bước này xóa hẳn, không qua Thùng rác.

5. Tìm file nên xóa:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\find-junk.ps1
   ```

   Một bảng hiện ra. Giữ Ctrl để chọn nhiều file, bấm **OK** để bỏ vào Thùng rác, hoặc **Cancel** để thoát.

6. Dọn Thùng rác để ổ C trống thêm.

### Cột Reason trong bảng

| Reason | Nghĩa |
|---|---|
| Large | File từ 300 MB trở lên. Chưa chắc là rác, hãy xem kỹ |
| Duplicate of ... | Bản trùng của file ghi phía sau. Bản gốc không bị liệt kê |
| Partial download or dump | File tải dở hoặc file ghi lỗi của phần mềm |
| Empty file | File 0 byte |
| Broken shortcut | Shortcut trỏ tới phần mềm đã gỡ |

### Lưu ý

- Nếu Windows báo file quá lớn và sẽ bị xóa hẳn, hãy bấm **No** khi còn phân vân.
- Script không đụng tới thư mục `.git` và file OneDrive chưa tải về máy.
- Nếu bảng không hiện ra, hãy gõ đúng lệnh `powershell` như trên.

## English

### What the scripts do

- `clean-temp.ps1`: Deletes temp files older than 3 days, left behind by Windows and installers. It also clears Chrome's cache when Chrome is closed. Passwords, bookmarks and history are not touched.
- `find-junk.ps1`: Lists large, duplicate, partial and empty files, and broken shortcuts. The files you pick go to the Recycle Bin.

### How to use

1. Click **Code**, choose **Download ZIP**, then extract it.
2. Open the extracted folder. Click the address bar, type `powershell` and press Enter.
3. Preview the temp files. This deletes nothing:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1
   ```

   The last line shows how much you can free, for example `Would delete: 8.61 GB`.

4. Close Chrome and any open installer, then delete the temp files:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1 -Apply
   ```

   **Note:** This deletes for good, not to the Recycle Bin.

5. Find files worth deleting:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\find-junk.ps1
   ```

   A table opens. Hold Ctrl to pick several files, click **OK** to send them to the Recycle Bin, or **Cancel** to leave.

6. Empty the Recycle Bin to free the space.

### The Reason column

| Reason | Meaning |
|---|---|
| Large | 300 MB or more. Not always junk, check first |
| Duplicate of ... | A copy of the file named after it. The original is never listed |
| Partial download or dump | An unfinished download or a program's crash dump |
| Empty file | A 0-byte file |
| Broken shortcut | A shortcut to a program that was removed |

### Notes

- If Windows says a file is too big and will be deleted for good, click **No** when unsure.
- The scripts leave `.git` folders and OneDrive files that are not downloaded alone.
- If no table opens, use the `powershell` command exactly as shown.
