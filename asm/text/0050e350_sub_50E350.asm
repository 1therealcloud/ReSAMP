.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_50E350
.text segment byte public use32 'CODE'
_sub_50E350:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
mov ecx, eax
mov dword ptr [ecx], edx
mov dword ptr [esp + 4], 0
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
