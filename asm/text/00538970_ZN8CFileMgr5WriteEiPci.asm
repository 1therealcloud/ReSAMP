.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fwrite:near
public _ZN8CFileMgr5WriteEiPci
.text segment byte public use32 'CODE'
_ZN8CFileMgr5WriteEiPci:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
push ecx
push 1
push edx
call near ptr _fwrite
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
