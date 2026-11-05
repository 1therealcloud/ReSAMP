.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_600600:near
public _sub_602B20
.text segment byte public use32 'CODE'
_sub_602B20:
mov edx, dword ptr [esp + 0Ch]
mov eax, ecx
mov ecx, dword ptr [esp + 010h]
push ecx
mov ecx, dword ptr [esp + 0Ch]
push edx
push ecx
mov ecx, dword ptr [esp + 010h]
imul ecx, ecx, 03Ch
add ecx, eax
call near ptr sub_600600
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
