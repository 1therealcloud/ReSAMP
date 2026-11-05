.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fseek:near
public _ZN8CFileMgr4SeekEiii
.text segment byte public use32 'CODE'
_ZN8CFileMgr4SeekEiii:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push eax
push ecx
push edx
call near ptr _fseek
add esp, 0Ch
test eax, eax
setne al
ret
db 090h,090h,090h
.text ends
end
