.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _RpUVAnimLinearKeyFrameMulRecip
public loc_7ccbc5
public loc_7ccbc7
.text segment byte public use32 'CODE'
_RpUVAnimLinearKeyFrameMulRecip:
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
sub esp, 020h
fld dword ptr [edx + 8]
fmul dword ptr [edx + 014h]
fld dword ptr [edx + 0Ch]
fmul dword ptr [edx + 010h]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_7ccbc5
fdivr dword ptr ds:[fOne]
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [ecx + 014h]
mov dword ptr [esp + 0Ch], eax
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 010h]
fld st(2)
fmul dword ptr [edx + 014h]
fld st(3)
fmul dword ptr [edx + 0Ch]
fchs
fxch st(4)
fmul dword ptr [edx + 010h]
fchs
fstp dword ptr [esp + 018h]
fxch st(3)
fld st(0)
fmul st(0), st(2)
fld st(4)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [ecx + 8]
fmul dword ptr [esp + 0Ch]
fxch st(3)
fmul dword ptr [esp + 4]
faddp st(3), st(0)
fxch st(2)
fstp dword ptr [ecx + 0Ch]
fxch st(1)
fadd st(0), st(1)
fmul dword ptr [esp + 018h]
fstp dword ptr [ecx + 010h]
fstp st(0)
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 4]
fmul dword ptr [esp + 018h]
fstp dword ptr [ecx + 014h]
jmp short loc_7ccbc7
loc_7ccbc5:
fstp st(0)
loc_7ccbc7:
fld dword ptr [ecx + 018h]
fsub dword ptr [edx + 018h]
fstp dword ptr [ecx + 018h]
fld dword ptr [ecx + 01Ch]
fsub dword ptr [edx + 01Ch]
fstp dword ptr [ecx + 01Ch]
add esp, 020h
ret
db 090h,090h,090h
.text ends
end
