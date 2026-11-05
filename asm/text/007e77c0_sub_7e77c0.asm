.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _calloc:near
public sub_7e77c0
.text segment byte public use32 'CODE'
sub_7e77c0:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
push eax
push ecx
call near ptr _calloc
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
