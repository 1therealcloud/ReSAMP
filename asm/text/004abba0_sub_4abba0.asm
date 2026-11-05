.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
public sub_4abba0
.text segment byte public use32 'CODE'
sub_4abba0:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], eax
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
add esp, 0Ch
ret 0Ch
db 090h
.text ends
end
