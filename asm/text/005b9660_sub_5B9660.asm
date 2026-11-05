.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B9660
.text segment byte public use32 'CODE'
_sub_5B9660:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], eax
or eax, 0FFFFFFFFh
mov dword ptr [ecx + 020h], eax
mov dword ptr [ecx + 024h], eax
mov dword ptr [ecx + 8], 8
mov dword ptr [ecx + 018h], 0C2C80000h
mov dword ptr [ecx + 01Ch], 03F800000h
mov byte ptr [ecx + 028h], 3
mov al, 1
ret 4
db 090h,090h
.text ends
end
