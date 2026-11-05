.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public sub_6e5280
.text segment byte public use32 'CODE'
sub_6e5280:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 4]
fsub dword ptr [esp + 028h]
xor cl, cl
fld dword ptr [esp + 8]
mov byte ptr [eax + 0Ch], cl
mov byte ptr [eax + 0Dh], cl
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fstp dword ptr [eax]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fstp dword ptr [eax + 8]
ret
db 090h,090h,090h
.text ends
end
