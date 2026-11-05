.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6040d0:near
public sub_606060
.text segment byte public use32 'CODE'
sub_606060:
mov edx, dword ptr [esp + 020h]
mov eax, ecx
mov ecx, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 020h]
imul ecx, ecx, 03Ch
push edx
add ecx, eax
call near ptr sub_6040d0
ret 024h
db 090h,090h,090h,090h,090h
.text ends
end
