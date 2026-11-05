.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CObject__SetCenterOfMass
.text segment byte public use32 'CODE'
CObject__SetCenterOfMass:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 4], edx
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
add ecx, 0A4h
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
