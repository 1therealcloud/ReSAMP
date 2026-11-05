.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager16SetEntryExitFlagEPKcjb:near
public _ZN17CEntryExitManager16SetEnabledByNameEPKcb
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager16SetEnabledByNameEPKcb:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push 04000h
push ecx
call near ptr _ZN17CEntryExitManager16SetEntryExitFlagEPKcjb
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
