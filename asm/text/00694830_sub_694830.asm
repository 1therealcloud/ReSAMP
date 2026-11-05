.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f5d80:near
public sub_694830
.text segment byte public use32 'CODE'
sub_694830:
mov eax, dword ptr [esp + 0Ch]
push eax
add ecx, 4
push ecx
mov ecx, dword ptr [esp + 0Ch]
push ecx
call near ptr sub_5f5d80
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
