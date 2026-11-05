.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f3b70:near
public _sub_694810
.text segment byte public use32 'CODE'
_sub_694810:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push eax
push ecx
push edx
call near ptr sub_5f3b70
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
