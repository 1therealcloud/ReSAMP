.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1800
.text segment byte public use32 'CODE'
sub_7d1800:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dl, byte ptr [esp + 0Ch]
mov dword ptr [eax + 060h], ecx
mov cl, byte ptr [esp + 010h]
mov byte ptr [eax + 064h], dl
mov byte ptr [eax + 065h], cl
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
