.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlaneTrail13RegisterPointE7CVector:near
extern unk_c713a8:byte
public _ZN12CPlaneTrails13RegisterPointE7CVectorj
.text segment byte public use32 'CODE'
_ZN12CPlaneTrails13RegisterPointE7CVectorj:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 01Ch]
shl ecx, 8
add ecx, offset unk_c713a8
call near ptr _ZN11CPlaneTrail13RegisterPointE7CVector
ret
db 090h,090h,090h,090h
.text ends
end
