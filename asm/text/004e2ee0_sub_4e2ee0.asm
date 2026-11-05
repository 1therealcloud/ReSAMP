.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpAnimBlendClumpGetAssociation:near
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern aFall_skydive_ac:byte
extern aPara_decel:byte
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern sub_4e2a90:near
extern sub_6011b0:near
extern unk_859014:byte
extern unk_8ae644:byte
extern unk_8ae648:byte
extern unk_8ae64c:byte
extern unk_8ae650:byte
extern unk_8ae654:byte
extern unk_8ae658:byte
extern unk_8ae660:byte
extern unk_8ae664:byte
extern unk_8ae668:byte
extern unk_8ae670:byte
extern unk_8ae674:byte
extern unk_8ae69c:byte
extern unk_8ae6a0:byte
extern unk_8ae6a4:byte
extern unk_b613bc:byte
extern unk_b613c0:byte
extern unk_b613cc:byte
public sub_4e2ee0
public loc_4e2f3c
public loc_4e2f47
public loc_4e2f4c
public loc_4e2f8c
public loc_4e2fc8
public loc_4e2fee
public loc_4e2ff8
public loc_4e3028
public loc_4e3030
public loc_4e3061
public loc_4e3063
public loc_4e307a
public loc_4e30e3
public loc_4e30fc
public loc_4e314e
public loc_4e315f
public loc_4e3167
public loc_4e31b5
public loc_4e31c6
public loc_4e31ce
public loc_4e31fa
public loc_4e320b
public loc_4e3213
public loc_4e3242
public loc_4e3298
public loc_4e32ba
public loc_4e32be
public loc_4e32c4
public loc_4e32ec
public loc_4e32ee
public loc_4e3311
public loc_4e3324
.text segment byte public use32 'CODE'
sub_4e2ee0:
sub esp, 018h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 094h]
mov dword ptr [esp + 01Ch], 0C2C80000h
mov dword ptr [esp + 0Ch], 03F800000h
mov byte ptr [esp + 0Bh], 1
xor bl, bl
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_4e3324
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 0FCh]
test ecx, ecx
je short loc_4e2f3c
mov cl, byte ptr [ecx + 036h]
and cl, 7
cmp cl, 2
je short loc_4e2f47
loc_4e2f3c:
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4e2f4c
loc_4e2f47:
mov byte ptr [esp + 0Bh], 0
loc_4e2f4c:
cmp dword ptr [eax + 0530h], 032h
jne near ptr loc_4e3063
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je near ptr loc_4e3063
mov ecx, dword ptr [eax + 0590h]
cmp ecx, 9
je short loc_4e2f8c
test ecx, ecx
jne near ptr loc_4e3063
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 09Ch]
test al, al
je near ptr loc_4e3063
loc_4e2f8c:
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 058Ch]
fld dword ptr [ecx + 04Ch]
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4e2fc8
fchs
loc_4e2fc8:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_4e3061
cmp byte ptr [ecx + 01B8h], 2
jne short loc_4e2fee
mov ecx, dword ptr ds:[unk_8ae654]
mov dword ptr [esp + 018h], ecx
jmp short loc_4e2ff8
loc_4e2fee:
mov edx, dword ptr ds:[unk_8ae650]
mov dword ptr [esp + 018h], edx
loc_4e2ff8:
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_4e3028
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_4e3030
mov dword ptr [esp + 0Ch], 0
jmp short loc_4e3030
loc_4e3028:
mov dword ptr [esp + 0Ch], 03F800000h
loc_4e3030:
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_b613bc]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_8ae658]
fstp dword ptr [esp + 0Ch]
jmp short loc_4e3063
loc_4e3061:
fstp st(0)
loc_4e3063:
mov ecx, dword ptr [esi + 094h]
mov ecx, dword ptr [ecx + 047Ch]
test ecx, ecx
je short loc_4e307a
call near ptr sub_6011b0
mov bl, al
loc_4e307a:
mov al, byte ptr [esp + 0Bh]
test al, al
je near ptr loc_4e3242
test bl, bl
mov eax, dword ptr [esi + 094h]
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fdiv dword ptr ds:[unk_8ae6a4]
fstp dword ptr [esp + 0Ch]
jne short loc_4e30fc
fld dword ptr [esp + 0Ch]
mov edx, dword ptr ds:[unk_8ae660]
fcomp dword ptr ds:[unk_8ae69c]
mov dword ptr [esp + 018h], edx
fnstsw ax
test ah, 5
jp short loc_4e30e3
mov dword ptr [esp + 0Ch], 0
jmp near ptr loc_4e3213
loc_4e30e3:
fld dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_8ae69c]
fdiv dword ptr ds:[unk_b613cc]
fstp dword ptr [esp + 0Ch]
jmp near ptr loc_4e31ce
loc_4e30fc:
mov edx, dword ptr [eax + 018h]
mov ecx, dword ptr ds:[unk_8ae664]
push offset aFall_skydive_ac
push edx
mov dword ptr [esp + 020h], ecx
call near ptr RpAnimBlendClumpGetAssociation
add esp, 8
test eax, eax
je short loc_4e3167
mov eax, dword ptr [eax + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 010h], eax
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_4e315f
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_4e314e
mov dword ptr [esp + 010h], 0
jmp short loc_4e3167
loc_4e314e:
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_4e3167
loc_4e315f:
mov dword ptr [esp + 010h], 03F800000h
loc_4e3167:
mov ecx, dword ptr [esi + 094h]
mov edx, dword ptr [ecx + 018h]
push offset aPara_decel
push edx
call near ptr RpAnimBlendClumpGetAssociation
add esp, 8
test eax, eax
je short loc_4e31ce
mov eax, dword ptr [eax + 018h]
fld dword ptr ds:[fOne]
mov dword ptr [esp + 014h], eax
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_4e31c6
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_4e31b5
mov dword ptr [esp + 014h], 0
jmp short loc_4e31ce
loc_4e31b5:
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_4e31ce
loc_4e31c6:
mov dword ptr [esp + 014h], 03F800000h
loc_4e31ce:
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_4e320b
fld dword ptr ds:[fZero]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_4e31fa
mov dword ptr [esp + 0Ch], 0
jmp short loc_4e3213
loc_4e31fa:
fld dword ptr ds:[fOne]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_4e3213
loc_4e320b:
mov dword ptr [esp + 0Ch], 03F800000h
loc_4e3213:
mov ecx, dword ptr [esp + 0Ch]
push ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 4
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_b613c0]
fmul dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_8ae668]
fstp dword ptr [esp + 0Ch]
loc_4e3242:
fld dword ptr ds:[unk_8ae644]
fmul dword ptr [esp + 010h]
fadd dword ptr ds:[fOne]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_8ae648]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_8ae64c]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fcom dword ptr [esi + 0158h]
fnstsw ax
test ah, 041h
jne short loc_4e3298
fld dword ptr ds:[unk_8ae670]
fadd dword ptr [esi + 0158h]
fcom st(1)
fnstsw ax
test ah, 5
jnp short loc_4e32be
jmp short loc_4e32ba
loc_4e3298:
fcom dword ptr [esi + 0158h]
fnstsw ax
test ah, 041h
jp short loc_4e32c4
fld dword ptr [esi + 0158h]
fsub dword ptr ds:[unk_8ae674]
fcom st(1)
fnstsw ax
test ah, 041h
je short loc_4e32be
loc_4e32ba:
fstp st(0)
fld st(0)
loc_4e32be:
fstp dword ptr [esi + 0158h]
loc_4e32c4:
fcom dword ptr ds:[unk_8ae6a0]
fnstsw ax
test ah, 5
jp short loc_4e32ec
fld dword ptr [esi + 0158h]
fcomp dword ptr ds:[unk_8ae6a0]
fnstsw ax
test ah, 5
jp short loc_4e32ec
fstp dword ptr [esi + 0158h]
jmp short loc_4e32ee
loc_4e32ec:
fstp st(0)
loc_4e32ee:
fld dword ptr [esi + 0158h]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jp short loc_4e3311
lea ecx, [esi + 0A8h]
pop esi
pop ebx
add esp, 018h
jmp near ptr _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
loc_4e3311:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0158h]
push edx
push eax
mov ecx, esi
call near ptr sub_4e2a90
loc_4e3324:
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
