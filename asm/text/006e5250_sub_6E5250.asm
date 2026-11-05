.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6E5250
.text segment byte public use32 'CODE'
_sub_6E5250:
mov edx, dword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], edx
mov dl, byte ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
mov cl, byte ptr [esp + 014h]
mov byte ptr [eax + 0Ch], dl
mov byte ptr [eax + 0Dh], cl
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
