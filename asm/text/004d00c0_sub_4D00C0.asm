.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D00C0
.text segment byte public use32 'CODE'
_sub_4D00C0:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
mov ecx, dword ptr [ecx]
fstp dword ptr [eax + 4]
mov dword ptr [eax], ecx
fstp dword ptr [eax + 8]
fstp dword ptr [eax + 0Ch]
ret 4
db 090h
.text ends
end
