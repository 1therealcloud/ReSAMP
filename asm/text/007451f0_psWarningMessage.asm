.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RsGlobal:byte
extern __imp_MessageBoxA:byte
public _psWarningMessage
.text segment byte public use32 'CODE'
_psWarningMessage:
mov eax, dword ptr ds:[RsGlobal]
mov ecx, dword ptr [esp + 4]
push 042030h
push eax
push ecx
push 0
call dword ptr ds:[__imp_MessageBoxA]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
