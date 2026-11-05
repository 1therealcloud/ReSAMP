.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??KD3DXVECTOR3@@QBE?AU0@M@Z
.text segment byte public use32 'CODE'
??KD3DXVECTOR3@@QBE?AU0@M@Z:
push ebp
mov ebp, esp
fld1
mov eax, dword ptr [ebp + 8]
fdiv dword ptr [ebp + 0Ch]
fst dword ptr [ebp + 0Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [ecx + 4]
fld dword ptr [ebp + 0Ch]
fmul dword ptr [ecx]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
pop ebp
ret 8
.text ends
end
