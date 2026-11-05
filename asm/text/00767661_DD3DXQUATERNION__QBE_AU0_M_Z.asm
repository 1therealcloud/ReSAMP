.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??DD3DXQUATERNION@@QBE?AU0@M@Z
.text segment byte public use32 'CODE'
??DD3DXQUATERNION@@QBE?AU0@M@Z:
push ebp
mov ebp, esp
fld dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp + 8]
fmul dword ptr [ecx + 0Ch]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [ecx + 4]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [ecx]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
fstp dword ptr [eax + 0Ch]
pop ebp
ret 8
.text ends
end
