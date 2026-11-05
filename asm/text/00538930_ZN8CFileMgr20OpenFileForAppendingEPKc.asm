.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fopen:near
extern aA:byte
public _ZN8CFileMgr20OpenFileForAppendingEPKc
.text segment byte public use32 'CODE'
_ZN8CFileMgr20OpenFileForAppendingEPKc:
mov eax, dword ptr [esp + 4]
push offset aA
push eax
call near ptr _fopen
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
