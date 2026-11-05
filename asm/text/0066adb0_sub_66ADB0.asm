.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1890:near
public _sub_66ADB0
.text segment byte public use32 'CODE'
_sub_66ADB0:
lea eax, [ecx + 02Ch]
push eax
lea edx, [ecx + 038h]
push edx
mov edx, dword ptr [esp + 0Ch]
lea eax, [ecx + 020h]
push eax
add ecx, 014h
push ecx
mov ecx, dword ptr [esp + 018h]
push ecx
push edx
call near ptr sub_5f1890
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
