.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern send:near
public _ZN10CNetworkPC9SendBytesEiPvm
.text segment byte public use32 'CODE'
_ZN10CNetworkPC9SendBytesEiPvm:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push 0
push eax
push ecx
push edx
call near ptr send
xor ecx, ecx
cmp eax, -1
sete cl
dec ecx
and eax, ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
