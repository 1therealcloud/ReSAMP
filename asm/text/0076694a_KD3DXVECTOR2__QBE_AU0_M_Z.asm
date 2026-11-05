.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??KD3DXVECTOR2@@QBE?AU0@M@Z
.text segment byte public use32 'CODE'
??KD3DXVECTOR2@@QBE?AU0@M@Z:
fld1
mov eax, dword ptr [esp + 4]
fdiv dword ptr [esp + 8]
fld st(0)
fmul dword ptr [ecx + 4]
fld st(1)
fmul dword ptr [ecx]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp st(0)
ret 8
.text ends
end
