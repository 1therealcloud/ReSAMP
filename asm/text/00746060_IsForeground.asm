.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ForegroundApp:byte
public _IsForeground
.text segment byte public use32 'CODE'
_IsForeground:
mov eax, dword ptr ds:[_ForegroundApp]
test eax, eax
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
