.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern unk_858628:byte
extern unk_858c54:byte
extern unk_858ca0:byte
extern unk_858cdc:byte
extern unk_858f9c:byte
extern unk_85a308:byte
extern unk_85a310:byte
public _ZN7CCamera8CamShakeEffff
public loc_50aa5d
public loc_50aa72
public loc_50aa9d
public loc_50aac4
public loc_50aad9
public loc_50ab09
.text segment byte public use32 'CODE'
_ZN7CCamera8CamShakeEffff:
sub esp, 0Ch
movzx eax, byte ptr [ecx + 059h]
imul eax, eax, 0238h
fld dword ptr [eax + ecx*1 + 0310h]
fsub dword ptr [esp + 014h]
fld dword ptr [eax + ecx*1 + 0314h]
fsub dword ptr [esp + 018h]
fld dword ptr [eax + ecx*1 + 0318h]
fsub dword ptr [esp + 01Ch]
add eax, ecx
fstp dword ptr [esp + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fsqrt
fstp st(1)
fcom dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
jne short loc_50aa5d
fstp st(0)
fld dword ptr ds:[unk_858628]
jmp short loc_50aa72
loc_50aa5d:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50aa72
fstp st(0)
fld dword ptr ds:[fZero]
loc_50aa72:
fmul qword ptr ds:[unk_85a308]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, dword ptr [ecx + 05Ch]
test edx, edx
fsubr qword ptr ds:[unk_85a310]
mov dword ptr [esp + 018h], edx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 018h]
jge short loc_50aa9d
fadd dword ptr ds:[unk_858c54]
loc_50aa9d:
fmul dword ptr ds:[unk_858cdc]
fsubr dword ptr [ecx + 012Ch]
fmul dword ptr [esp + 014h]
fcom dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jnp short loc_50aac4
fstp st(0)
fld dword ptr ds:[unk_858ca0]
jmp short loc_50aad9
loc_50aac4:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_50aad9
fstp st(0)
fld dword ptr ds:[fZero]
loc_50aad9:
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858f9c]
fst dword ptr [esp + 010h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_50ab09
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 012Ch], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 05Ch], edx
loc_50ab09:
add esp, 0Ch
ret 010h
db 090h
.text ends
end
