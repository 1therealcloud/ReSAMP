.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern dummy_41C050:near
extern fZero:byte
extern g_blendDistInv_:byte
extern sub_41b980:near
extern sub_434400:near
extern sub_49d420:near
extern sub_49d610:near
extern unk_858b1c:byte
extern unk_858cb0:byte
public sub_434790
public loc_4347d0
public loc_4347e0
public loc_4347e3
public loc_434852
public loc_434885
public loc_43489f
public loc_4348e3
public loc_4348fb
.text segment byte public use32 'CODE'
sub_434790:
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
mov al, byte ptr [esi + 020h]
add eax, edx
test al, 3
jne short loc_4347e3
push 0
push esi
call near ptr sub_49d610
add esp, 8
test al, al
jne short loc_4347d0
push esi
call near ptr sub_49d420
add esp, 4
test al, al
jne short loc_4347d0
push esi
call near ptr sub_434400
fstp dword ptr [esi + 03CCh]
jmp short loc_4347e0
loc_4347d0:
push esi
call near ptr dummy_41C050
mov dword ptr [esi + 03CCh], 0
loc_4347e0:
add esp, 4
loc_4347e3:
mov ecx, dword ptr [esi + 03CCh]
mov dword ptr [esp + 8], ecx
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 03C8h]
fnstsw ax
test ah, 5
jp near ptr loc_43489f
fld dword ptr [esi + 03C8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_4348fb
fld dword ptr [esi + 03C8h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_434852
fld dword ptr [esi + 03C8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_4348fb
push 0
lea ecx, [esi + 0390h]
call near ptr sub_41b980
pop esi
ret
loc_434852:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858cb0]
fsubr dword ptr [esi + 03C8h]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_434885
fstp dword ptr [esp + 8]
lea ecx, [esi + 0390h]
mov eax, dword ptr [esp + 8]
push eax
call near ptr sub_41b980
pop esi
ret
loc_434885:
mov edx, dword ptr [esp + 8]
fstp st(0)
mov eax, edx
push eax
lea ecx, [esi + 0390h]
mov dword ptr [esp + 0Ch], edx
call near ptr sub_41b980
pop esi
ret
loc_43489f:
fld dword ptr [esp + 8]
fcomp dword ptr [esi + 03C8h]
fnstsw ax
test ah, 041h
jne short loc_4348fb
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[g_blendDistInv_]
fadd dword ptr [esi + 03C8h]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_4348e3
fstp dword ptr [esp + 8]
lea ecx, [esi + 0390h]
mov edx, dword ptr [esp + 8]
push edx
call near ptr sub_41b980
pop esi
ret
loc_4348e3:
mov ecx, dword ptr [esp + 8]
fstp st(0)
mov edx, ecx
mov dword ptr [esp + 8], ecx
push edx
lea ecx, [esi + 0390h]
call near ptr sub_41b980
loc_4348fb:
pop esi
ret
db 090h,090h,090h
.text ends
end
