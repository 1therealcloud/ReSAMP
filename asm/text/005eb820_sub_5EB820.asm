.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_5EB2A0:near
public _sub_5EB820
.text segment byte public use32 'CODE'
_sub_5EB820:
push ecx
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 010h]
push ecx
mov ecx, dword ptr [esp + 010h]
push edx
push eax
push ecx
call near ptr dummy_5EB2A0
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
