.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol:near
extern unk_859ef8:byte
extern unk_87b0f8:byte
public sub_794fac
public loc_794fca
public loc_794fd2
public loc_794fed
public loc_794ff3
public loc_794ffa
public loc_79500b
public loc_79500d
public loc_795010
public loc_795012
.text segment byte public use32 'CODE'
sub_794fac:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 8]
mov eax, dword ptr [esi]
sub eax, 0
je short loc_794ffa
dec eax
je short loc_794fd2
dec eax
je short loc_794fd2
dec eax
je short loc_794fca
mov eax, 080004005h
jmp short loc_795012
loc_794fca:
fld qword ptr [ebp + 0Ch]
fstp qword ptr [esi + 8]
jmp short loc_795010
loc_794fd2:
fld qword ptr [ebp + 0Ch]
fcomp qword ptr ds:[unk_859ef8]
fld qword ptr [ebp + 0Ch]
fnstsw ax
test ah, 1
jne short loc_794fed
fadd qword ptr ds:[unk_87b0f8]
jmp short loc_794ff3
loc_794fed:
fsub qword ptr ds:[unk_87b0f8]
loc_794ff3:
call near ptr __ftol
jmp short loc_79500d
loc_794ffa:
fldz
fcomp qword ptr [ebp + 0Ch]
fnstsw ax
test ah, 044h
jnp short loc_79500b
xor eax, eax
inc eax
jmp short loc_79500d
loc_79500b:
xor eax, eax
loc_79500d:
mov dword ptr [esi + 8], eax
loc_795010:
xor eax, eax
loc_795012:
pop esi
pop ebp
ret 010h
.text ends
end
