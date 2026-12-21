# Dọn ổ C từng bước / Clean up drive C, step by step

Bộ này có 2 file, dùng khi ổ C bị đầy. Cả hai chỉ chạy trên Windows.

This kit has 2 files for when drive C is full. Both run on Windows only.

- `clean-temp.ps1`: Xóa file tạm mà Windows và các trình cài đặt bỏ lại. / Deletes temporary files left behind by Windows and installers.
- `find-junk.ps1`: Tìm file nên xóa, rồi để bạn chọn file nào bỏ vào Thùng rác. / Finds files worth deleting and lets you pick which ones go to the Recycle Bin.

Làm lần lượt từ bước 1 tới bước 6. Mất khoảng 10 phút.

Go through steps 1 to 6 in order. It takes about 10 minutes.

---

## Bước 1: Chuẩn bị / Step 1: Get ready

1. Trên trang này, bấm nút xanh Code rồi chọn Download ZIP.
2. Bấm chuột phải vào file ZIP vừa tải, chọn Extract All rồi giải nén vào một thư mục, ví dụ `D:\don-o-c`.
3. Đóng các trình cài đặt đang mở, như Visual Studio Installer.

EN:

1. On this page, click the green Code button, then Download ZIP.
2. Right-click the downloaded ZIP, choose Extract All and extract it to a folder, for example `D:\don-o-c`.
3. Close any installer that is open, such as Visual Studio Installer.

## Bước 2: Mở PowerShell trong thư mục đó / Step 2: Open PowerShell in that folder

1. Mở thư mục đó bằng File Explorer.
2. Bấm vào thanh địa chỉ ở phía trên, gõ `powershell` rồi nhấn Enter.

Một cửa sổ xanh hoặc đen hiện ra, mở sẵn ở thư mục đó. Đừng nhấp đúp vào file `.ps1`, vì Windows chỉ mở nó bằng Notepad.

Ghi lại dung lượng trống hiện tại để so sánh lúc cuối:

EN:

1. Open the folder in File Explorer.
2. Click the address bar at the top, type `powershell` and press Enter.

A blue or black window opens, already in that folder. Do not double-click a `.ps1` file: Windows only opens it in Notepad.

Write down the current free space so you can compare at the end:

```powershell
"{0:N1} GB free" -f ((Get-PSDrive C).Free / 1GB)
```

## Bước 3: Xem trước file tạm / Step 3: Preview the temporary files

Lệnh này chỉ liệt kê, chưa xóa gì:

EN: This command only lists files. It deletes nothing.

```powershell
powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1
```

Kết quả trông như sau. Mỗi dòng là một mục trong thư mục Temp, nơi phần mềm để file tạm. Dòng cuối là tổng dung lượng có thể dọn.

EN: The output looks like this. Each line is one item in your Temp folder, where programs keep temporary files. The last line is the total you can free.

```text
 1,328.4 MB  hqkg2zgw
 6,926.4 MB  rmykpqvc
    70.7 MB  tmpgbj2amn8
Would delete: 8.61 GB
```

Script chỉ chọn mục không thay đổi trong 3 ngày, nên không đụng tới file phần mềm đang dùng.

EN: The script only picks items unchanged for 3 days, so it leaves files that programs are using alone.

## Bước 4: Xóa file tạm / Step 4: Delete the temporary files

Nếu con số ở bước 3 ổn, chạy:

EN: If the number from step 3 looks fine, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\clean-temp.ps1 -Apply
```

Dòng cuối đổi thành `Deleted: ... GB`. File đang được mở sẽ được bỏ qua, script chỉ báo một dòng `WARNING` rồi chạy tiếp.

Cẩn thận: Lệnh có `-Apply` xóa hẳn, không qua Thùng rác.

EN: The last line changes to `Deleted: ... GB`. Files that are still open are skipped: the script prints a `WARNING` line and carries on.

Careful: With `-Apply` the files are deleted for good. They do not go to the Recycle Bin.

## Bước 5: Tìm và chọn file nên xóa / Step 5: Find and pick files to delete

```powershell
powershell -ExecutionPolicy Bypass -File .\find-junk.ps1
```

Script quét Downloads, Desktop, Documents, Videos, Pictures và Music. Sau đó một bảng hiện ra. Cột Reason cho biết vì sao file có mặt trong danh sách.

EN: The script scans Downloads, Desktop, Documents, Videos, Pictures and Music. Then a table opens. The Reason column says why each file is listed.

| Reason | Nghĩa | Meaning |
|---|---|---|
| Large | File từ 300 MB trở lên. Chỉ là file lớn, chưa chắc là rác | 300 MB or more. Big, not necessarily junk |
| Duplicate of ... | Bản trùng của file ghi sau chữ "of". Bản gốc không bị đưa vào nhóm này | A copy of the file named after "of". The original is never listed as a copy |
| Partial download or dump | File tải dở, hoặc file ghi lại lỗi của phần mềm | An unfinished download, or a crash dump from a program |
| Empty file | Tài liệu, ảnh, video hay file nén có dung lượng 0 byte | A document, image, video or archive of 0 bytes |
| Broken shortcut | Shortcut trên Desktop trỏ tới phần mềm không còn trên máy | A Desktop shortcut to a program that is gone |

Cách chọn:

1. Bấm vào một dòng. Giữ Ctrl rồi bấm thêm để chọn nhiều dòng.
2. Bấm OK để bỏ file đã chọn vào Thùng rác. Bấm Cancel nếu muốn thoát mà không xóa gì.
3. Windows hỏi lại từng file. Đọc kỹ rồi mới bấm Yes.

Mẹo: Lần đầu, hãy thử chọn một shortcut hỏng để quen cách làm.

EN:

1. Click a row. Hold Ctrl and click to select more rows.
2. Click OK to send the selected files to the Recycle Bin. Click Cancel to leave without deleting anything.
3. Windows asks again for each file. Read it, then click Yes.

Tip: The first time, try with a broken shortcut to get used to it.

Lưu ý / Notes:

- Nếu Windows báo file quá lớn và sẽ bị xóa hẳn, hãy bấm No khi còn phân vân. / If Windows says a file is too big and will be deleted for good, click No when unsure.
- Script bỏ qua thư mục `.git` của dự án code và file OneDrive chưa tải về máy. / The script skips `.git` folders of code projects and OneDrive files that are not downloaded.
- Script không phát hiện được file hỏng nội dung, ví dụ video không mở được. / The script cannot spot files with damaged content, such as a video that will not play.
- Nếu bảng không hiện ra, có thể bạn đang dùng PowerShell 7. Hãy gõ đúng lệnh `powershell` như trên. / If no table opens, you may be in PowerShell 7. Use the `powershell` command exactly as shown.

## Bước 6: Dọn Thùng rác và kiểm tra / Step 6: Empty the Recycle Bin and check

File trong Thùng rác vẫn chiếm chỗ. Khi đã chắc chắn, bấm chuột phải vào Thùng rác trên Desktop rồi chọn "Empty Recycle Bin".

Chạy lại lệnh ở bước 2 và so với con số đã ghi.

EN: Files in the Recycle Bin still take space. When you are sure, right-click the Recycle Bin on the Desktop and choose "Empty Recycle Bin".

Run the command from step 2 again and compare with the number you wrote down.

```powershell
"{0:N1} GB free" -f ((Get-PSDrive C).Free / 1GB)
```

## Nếu vẫn đầy / If it is still full

- Chuyển file lớn còn cần dùng sang ổ khác. / Move big files you still need to another drive.
- Xóa ảnh và video cũ của Zalo bằng phần cài đặt trong Zalo. / Clear old Zalo photos and videos from Zalo's own settings.
- Gỡ phần mềm không còn dùng trong Settings > Apps. / Uninstall programs you no longer use in Settings > Apps.
