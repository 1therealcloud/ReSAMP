.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d03b0:near
public sub_7d0380
.text segment byte public use32 'CODE'
sub_7d0380:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push 0
push 0
push 0
push eax
mov eax, dword ptr [esp + 014h]
push ecx
push edx
push eax
call near ptr sub_7d03b0
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
