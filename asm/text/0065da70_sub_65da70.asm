.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
public sub_65da70
.text segment byte public use32 'CODE'
sub_65da70:
sub esp, 018h
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], edx
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 018h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 8], edx
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
add esp, 018h
ret 018h
.text ends
end
