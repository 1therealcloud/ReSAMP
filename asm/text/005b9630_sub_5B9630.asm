.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B9630
.text segment byte public use32 'CODE'
_sub_5B9630:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], eax
xor eax, eax
or edx, 0FFFFFFFFh
mov byte ptr [ecx], al
mov byte ptr [ecx + 1], al
mov byte ptr [ecx + 01Ch], al
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 8], 8
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], edx
mov al, 1
ret 4
db 090h,090h,090h,090h
.text ends
end
