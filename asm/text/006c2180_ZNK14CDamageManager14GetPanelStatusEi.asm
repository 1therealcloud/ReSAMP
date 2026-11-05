.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK14CDamageManager14GetPanelStatusEi
.text segment byte public use32 'CODE'
_ZNK14CDamageManager14GetPanelStatusEi:
mov eax, ecx
mov eax, dword ptr [eax + 014h]
xor ecx, ecx
mov cl, byte ptr [esp + 4]
shl cl, 2
shr eax, cl
and eax, 0Fh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
