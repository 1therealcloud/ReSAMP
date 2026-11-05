.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5FEB20
.text segment byte public use32 'CODE'
_sub_5FEB20:
mov dl, byte ptr [esp + 8]
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov byte ptr [eax + 9], cl
mov cl, byte ptr [esp + 4]
mov byte ptr [eax + 0Ch], cl
mov cl, byte ptr [esp + 0Ch]
mov byte ptr [eax + 0Dh], dl
mov byte ptr [eax + 0Eh], cl
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
