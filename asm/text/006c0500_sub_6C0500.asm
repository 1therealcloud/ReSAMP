.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _sub_6C0500
.text segment byte public use32 'CODE'
_sub_6C0500:
fld dword ptr [ecx + 0760h]
mov eax, dword ptr [esp + 4]
fsub dword ptr [ecx + 0768h]
fld dword ptr [ecx + 0764h]
fsub dword ptr [ecx + 076Ch]
fld dword ptr ds:[fOne]
fsub dword ptr [ecx + 0830h]
fmul st(0), st(2)
fld st(1)
fmul dword ptr [ecx + 0830h]
faddp st(1), st(0)
fstp dword ptr [eax]
fxch st(1)
fsub st(0), st(1)
fld dword ptr [ecx + 082Ch]
mov ecx, dword ptr [esp + 8]
fpatan
fstp st(1)
fstp dword ptr [ecx]
ret 8
db 090h,090h,090h
.text ends
end
