.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??_0D3DXVECTOR3@@QAEAAU0@M@Z
.text segment byte public use32 'CODE'
??_0D3DXVECTOR3@@QAEAAU0@M@Z:
fld1
mov eax, ecx
fdiv dword ptr [esp + 4]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fmul dword ptr [eax + 8]
fstp dword ptr [eax + 8]
ret 4
.text ends
end
