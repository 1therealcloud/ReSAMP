.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern fZero:byte
extern unk_858c54:byte
extern unk_858ca0:byte
extern unk_858cdc:byte
public _Z13CamShakeNoPosP7CCameraf
public loc_50a98e
public loc_50a9b1
public loc_50a9c6
public loc_50a9e7
.text segment byte public use32 'CODE'
_Z13CamShakeNoPosP7CCameraf:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [ecx + 05Ch]
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_50a98e
fadd dword ptr ds:[unk_858c54]
loc_50a98e:
fmul dword ptr ds:[unk_858cdc]
fsubr dword ptr [ecx + 012Ch]
fcom dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jnp short loc_50a9b1
fstp st(0)
fld dword ptr ds:[unk_858ca0]
jmp short loc_50a9c6
loc_50a9b1:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_50a9c6
fstp st(0)
fld dword ptr ds:[fZero]
loc_50a9c6:
fld dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_50a9e7
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 012Ch], edx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 05Ch], eax
loc_50a9e7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
