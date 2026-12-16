#Persistent
#SingleInstance Force ; Tự động đè lên phiên bản cũ, đéo hỏi nhiều
SetTitleMatchMode, 2

; Quét mỗi 50ms để giảm tải và tăng độ ổn định
SetTimer, AutoPasteFilePath, 50
return

AutoPasteFilePath:
    ; Nếu phát hiện cửa sổ Open/Save/Chọn tệp xuất hiện
    if WinActive("ahk_class #32770")
    {
        ; Kiểm tra clipboard xem có đường dẫn không
        if (InStr(Clipboard, ":") or InStr(Clipboard, "\"))
        {
            ; Điền thẳng nội dung clipboard vào ô Control có tên là "Edit1" 
            ; (Edit1 là cái ô nhập File Name chuẩn của Windows, dùng cách này đéo sợ hụt)
            ControlSetText, Edit1, %Clipboard%, ahk_class #32770
            
            ControlSend, Edit1, {Enter}, ahk_class #32770
            
            ; Đợi cho đến khi cửa sổ này đóng hẳn thì mới quét tiếp lượt sau
            WinWaitClose, ahk_class #32770
        }
    }
return