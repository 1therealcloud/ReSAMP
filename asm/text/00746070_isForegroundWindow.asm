.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c920ec:byte
public _isForegroundWindow
.text segment byte public use32 'CODE'
_isForegroundWindow:
mov eax, dword ptr ds:[unk_c920ec]
test eax, eax
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
