.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10_rwInvSqrtf:near
extern fOne:byte
public _MatrixQueryRotateDegenerateUnitAxis
public loc_7f2978
public loc_7f29ac
public loc_7f29cf
.text segment byte public use32 'CODE'
_MatrixQueryRotateDegenerateUnitAxis:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
fld dword ptr [esi]
fcomp dword ptr [esi + 014h]
fnstsw ax
and eax, 04100h
jne short loc_7f2978
fld dword ptr [esi]
fcomp dword ptr [esi + 028h]
fnstsw ax
and eax, 04100h
jne short loc_7f29ac
fld dword ptr [esi]
fadd dword ptr ds:[fOne]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 4]
fld dword ptr [esi + 010h]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 8]
fld dword ptr [esi + 020h]
fadd dword ptr [esi + 8]
fstp dword ptr [esp + 0Ch]
jmp short loc_7f29cf
loc_7f2978:
fld dword ptr [esi + 014h]
fcomp dword ptr [esi + 028h]
fnstsw ax
and eax, 04100h
jne short loc_7f29ac
fld dword ptr [esi + 014h]
fadd dword ptr ds:[fOne]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 8]
fld dword ptr [esi + 024h]
fadd dword ptr [esi + 018h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 010h]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 4]
jmp short loc_7f29cf
loc_7f29ac:
fld dword ptr [esi + 028h]
fadd dword ptr ds:[fOne]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esi + 020h]
fadd dword ptr [esi + 8]
fstp dword ptr [esp + 4]
fld dword ptr [esi + 024h]
fadd dword ptr [esi + 018h]
fstp dword ptr [esp + 8]
loc_7f29cf:
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
push ecx
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [esp]
call near ptr _Z10_rwInvSqrtf
fld dword ptr [esp + 8]
mov eax, dword ptr [esp + 01Ch]
add esp, 4
fmul st(0), st(1)
fstp dword ptr [eax]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr [eax + 4]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [eax + 8]
mov eax, esi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
