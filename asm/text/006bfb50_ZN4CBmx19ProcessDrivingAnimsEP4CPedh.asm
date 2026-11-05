.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern __CIpow:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern g_blendDistInv_:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c80:byte
extern unk_858c84:byte
extern unk_858cc8:byte
extern unk_8594f0:byte
extern unk_859948:byte
extern unk_859ef8:byte
extern unk_8714e0:byte
extern unk_8714e4:byte
extern unk_8714e8:byte
extern unk_8714ec:byte
extern unk_8714f0:byte
extern unk_8714f4:byte
extern unk_8714f8:byte
extern unk_8714fc:byte
extern unk_871500:byte
extern unk_871504:byte
extern unk_871508:byte
extern unk_87150c:byte
extern unk_871510:byte
public _ZN4CBmx19ProcessDrivingAnimsEP4CPedh
public loc_6bfb7b
public loc_6bfbc3
public loc_6bfbd6
public loc_6bfc94
public loc_6bfcaf
public loc_6bfcb5
public loc_6bfd1e
public loc_6bfd53
public loc_6bfd67
public loc_6bfdaf
public loc_6bfdd0
public loc_6bfde6
public loc_6bfdf4
public loc_6bfdf6
public loc_6bfe57
public loc_6bfe78
public loc_6bfed5
public loc_6bfede
public loc_6bff02
public loc_6bff23
public loc_6bff27
public loc_6bff2e
public loc_6bff5e
public loc_6bff7e
public loc_6bff9c
public loc_6bffdc
public loc_6bfffd
public loc_6bffff
public loc_6c0016
public loc_6c002d
public loc_6c0033
public loc_6c0061
public loc_6c008a
public loc_6c008c
public loc_6c00b0
public loc_6c00d4
public loc_6c00e9
public loc_6c00f4
public loc_6c011a
public loc_6c0134
public loc_6c0144
public loc_6c0146
public loc_6c0161
public loc_6c019f
public loc_6c01da
public loc_6c020e
public loc_6c0225
public loc_6c0241
public loc_6c02c1
public loc_6c02e5
public loc_6c0344
public loc_6c0362
public loc_6c036b
public loc_6c0371
public loc_6c0387
.text segment byte public use32 'CODE'
_ZN4CBmx19ProcessDrivingAnimsEP4CPedh:
sub esp, 010h
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov esi, ecx
test dword ptr [esi + 01Ch], 020000h
je short loc_6bfb7b
test ebp, ebp
je near ptr loc_6c0387
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6c0387
loc_6bfb7b:
mov byte ptr [esi + 07B4h], 1
mov byte ptr [esi + 07B5h], 1
mov eax, dword ptr [ebp + 018h]
push 0CEh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_6bfbc3
fld dword ptr ds:[fOne]
fsub dword ptr [eax + 018h]
fmul dword ptr [esi + 0820h]
fld dword ptr ds:[unk_87150c]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fst dword ptr [esi + 0820h]
jmp near ptr loc_6c0371
loc_6bfbc3:
mov eax, dword ptr [ebp + 0480h]
test eax, eax
je short loc_6bfbd6
push 0
mov ecx, ebp
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
loc_6bfbd6:
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
mov ecx, dword ptr [ebp + 018h]
fld dword ptr [esi + 048h]
add eax, 010h
fmul dword ptr [eax + 4]
push ebx
push edi
push 0CFh
faddp st(1), st(0)
push ecx
fld dword ptr [eax]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [ebp + 018h]
push 0D0h
push edx
mov edi, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebx, eax
mov eax, dword ptr [ebp + 018h]
push 0C4h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [ebp + 018h]
push 0C5h
push ecx
mov dword ptr [esp + 034h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [ebp + 018h]
push 0C7h
push edx
mov dword ptr [esp + 040h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 044h], eax
mov eax, dword ptr [ebp + 018h]
push 0CAh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 030h
test eax, eax
mov dword ptr [esp + 024h], eax
jne short loc_6bfc94
mov ecx, dword ptr [ebp + 018h]
push 0CBh
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov dword ptr [esp + 024h], eax
jne short loc_6bfc94
mov edx, dword ptr [ebp + 018h]
push 0CCh
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
mov dword ptr [esp + 024h], eax
loc_6bfc94:
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne short loc_6bfcaf
fld dword ptr ds:[unk_8714e4]
jmp short loc_6bfcb5
loc_6bfcaf:
fld dword ptr ds:[unk_8714e0]
loc_6bfcb5:
fld dword ptr [esi + 0648h]
fabs
fcomp st(1)
fnstsw ax
test ah, 5
jp near ptr loc_6c008a
fcomp dword ptr [esi + 0650h]
fnstsw ax
test ah, 041h
jne near ptr loc_6c008c
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_8714ec]
fnstsw ax
test ah, 041h
jne near ptr loc_6c008c
mov eax, dword ptr [esp + 024h]
test eax, eax
jne near ptr loc_6c008c
cmp word ptr [esi + 022h], 01FEh
jne short loc_6bfd53
mov al, byte ptr [esi + 04B4h]
cmp al, 1
jae short loc_6bfd1e
fld dword ptr ds:[unk_8714fc]
mov dword ptr [esp + 024h], 0
jmp short loc_6bfd67
loc_6bfd1e:
fld dword ptr ds:[unk_8714f8]
mov ecx, dword ptr [esi + 0384h]
fmul dword ptr [esp + 010h]
movzx edx, al
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
fmul dword ptr [ecx + 088h]
fsub dword ptr ds:[unk_858c84]
fdivp st(1), st(0)
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_8714fc]
jmp short loc_6bfd67
loc_6bfd53:
fld dword ptr ds:[unk_8714f0]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_8714f4]
loc_6bfd67:
fld dword ptr [esi + 0818h]
xor cl, cl
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
jne short loc_6bfdf4
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_6bfdf6
test ebx, ebx
je short loc_6bfdaf
fld dword ptr [ebx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6bfdd0
fld dword ptr [ebx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6bfdd0
loc_6bfdaf:
mov eax, dword ptr [esi + 0640h]
mov ecx, dword ptr [ebp + 018h]
push 040800000h
push 0D0h
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ebx, eax
mov cl, 1
loc_6bfdd0:
mov eax, 1
or word ptr [ebx + 02Eh], ax
test edi, edi
je short loc_6bfde6
or word ptr [edi + 02Eh], ax
jmp near ptr loc_6bff27
loc_6bfde6:
mov eax, dword ptr [esp + 024h]
mov dword ptr [ebx + 024h], eax
mov edi, ebx
jmp near ptr loc_6bff2e
loc_6bfdf4:
fstp st(0)
loc_6bfdf6:
fld dword ptr [esi + 049Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_6bfede
fld dword ptr [esi + 0818h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je near ptr loc_6bfede
mov dl, byte ptr [esi + 036h]
and dl, 0F8h
cmp dl, 010h
je near ptr loc_6bfede
test edi, edi
je short loc_6bfe57
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6bfe78
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6bfe78
loc_6bfe57:
mov eax, dword ptr [esi + 0640h]
mov ecx, dword ptr [ebp + 018h]
push 040800000h
push 0CFh
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov edi, eax
mov cl, 1
loc_6bfe78:
and byte ptr [edi + 02Eh], 0FEh
test byte ptr [esi + 0428h], 020h
jne near ptr loc_6bff2e
fld dword ptr [esi + 0720h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6bfed5
fld dword ptr [esi + 0724h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6bfed5
fld dword ptr [esi + 0728h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jnp short loc_6bfed5
fld dword ptr [esi + 072Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6bff2e
loc_6bfed5:
mov byte ptr [esi + 0834h], 1
jmp short loc_6bff2e
loc_6bfede:
test edi, edi
je short loc_6bff02
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6bff23
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6bff23
loc_6bff02:
mov edx, dword ptr [esi + 0640h]
mov eax, dword ptr [ebp + 018h]
push 040800000h
push 0CFh
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov edi, eax
mov cl, 1
loc_6bff23:
or byte ptr [edi + 02Eh], 1
loc_6bff27:
mov edx, dword ptr [esp + 024h]
mov dword ptr [edi + 024h], edx
loc_6bff2e:
test edi, edi
je near ptr loc_6c0016
test cl, cl
je near ptr loc_6bffff
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_6bff5e
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6bff5e
fld dword ptr ds:[unk_871504]
jmp short loc_6bff9c
loc_6bff5e:
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_6bff7e
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6bff7e
fld dword ptr ds:[unk_871508]
jmp short loc_6bff9c
loc_6bff7e:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
je short loc_6bffff
fld dword ptr [eax + 018h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_6bffff
fld dword ptr ds:[unk_87150c]
loc_6bff9c:
fcom dword ptr ds:[unk_859948]
fnstsw ax
test ah, 041h
jne short loc_6bfffd
fld dword ptr ds:[unk_871500]
fsub st(0), st(1)
fmul dword ptr ds:[unk_8594f0]
fstp dword ptr [esp + 024h]
fstp st(0)
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6bffdc
fld dword ptr [esp + 024h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 024h]
loc_6bffdc:
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 010h]
push ecx
fmul dword ptr [esp + 028h]
mov ecx, edi
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 0820h], ecx
jmp short loc_6c0033
loc_6bfffd:
fstp st(0)
loc_6bffff:
fld dword ptr [edi + 020h]
mov edx, dword ptr [edi + 014h]
fdiv dword ptr [edx + 010h]
fmul dword ptr ds:[_twoPi]
fsubr dword ptr ds:[unk_871500]
jmp short loc_6c002d
loc_6c0016:
fld dword ptr ds:[unk_871510]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 0820h]
loc_6c002d:
fstp dword ptr [esi + 0820h]
loc_6c0033:
fld dword ptr [esi + 0654h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
je short loc_6c0061
fld dword ptr [esi + 0658h]
fabs
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 041h
jne near ptr loc_6c0241
loc_6c0061:
fld dword ptr ds:[unk_8714e8]
fmul dword ptr [esi + 0654h]
fstp dword ptr [esi + 0654h]
fld dword ptr ds:[unk_8714e8]
fmul dword ptr [esi + 0658h]
fstp dword ptr [esi + 0658h]
jmp near ptr loc_6c0241
loc_6c008a:
fstp st(0)
loc_6c008c:
test edi, edi
je short loc_6c00b0
fld dword ptr [edi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6c00b0
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6c00d4
loc_6c00b0:
test ebx, ebx
je short loc_6c011a
fld dword ptr [ebx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6c011a
fld dword ptr [ebx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c011a
loc_6c00d4:
test edi, edi
mov ecx, 0FFFEh
mov eax, 0C1000000h
je short loc_6c00e9
and word ptr [edi + 02Eh], cx
mov dword ptr [edi + 01Ch], eax
loc_6c00e9:
test ebx, ebx
je short loc_6c00f4
and word ptr [ebx + 02Eh], cx
mov dword ptr [ebx + 01Ch], eax
loc_6c00f4:
fld dword ptr ds:[unk_8714e8]
fmul dword ptr [esi + 0654h]
fstp dword ptr [esi + 0654h]
fld dword ptr ds:[unk_8714e8]
fmul dword ptr [esi + 0658h]
fstp dword ptr [esi + 0658h]
jmp short loc_6c0134
loc_6c011a:
mov eax, dword ptr [esi + 063Ch]
push 0
push eax
lea ecx, [esi + 0640h]
push ecx
push esi
push ebp
call near ptr _ZN5CBike17ProcessRiderAnimsEP4CPedP8CVehicleP13CRideAnimDataP17tBikeHandlingDatas
add esp, 014h
loc_6c0134:
test edi, edi
jne short loc_6c0146
test ebx, ebx
jne short loc_6c0144
mov dword ptr [esi + 0820h], ebx
jmp short loc_6c0161
loc_6c0144:
mov edi, ebx
loc_6c0146:
fld dword ptr [edi + 020h]
mov edx, dword ptr [edi + 014h]
fdiv dword ptr [edx + 010h]
fmul dword ptr ds:[_twoPi]
fsubr dword ptr ds:[unk_871500]
fstp dword ptr [esi + 0820h]
loc_6c0161:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je short loc_6c019f
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6c019f
fld dword ptr ds:[fOne]
fsub dword ptr [ecx + 018h]
fmul dword ptr [esi + 0820h]
fld dword ptr ds:[unk_871504]
fmul dword ptr [ecx + 018h]
mov byte ptr [esi + 0834h], 1
faddp st(1), st(0)
jmp near ptr loc_6c0225
loc_6c019f:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_6c01da
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6c01da
fld dword ptr ds:[fOne]
fsub dword ptr [ecx + 018h]
fmul dword ptr [esi + 0820h]
fld dword ptr ds:[unk_871508]
fmul dword ptr [ecx + 018h]
mov byte ptr [esi + 0834h], 1
faddp st(1), st(0)
jmp short loc_6c0225
loc_6c01da:
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
je short loc_6c020e
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6c020e
fld dword ptr ds:[fOne]
fsub dword ptr [ecx + 018h]
fmul dword ptr [esi + 0820h]
fld dword ptr ds:[unk_87150c]
fmul dword ptr [ecx + 018h]
faddp st(1), st(0)
jmp short loc_6c0225
loc_6c020e:
fld dword ptr ds:[unk_871510]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fmul dword ptr [esi + 0820h]
loc_6c0225:
mov eax, dword ptr [esp + 024h]
fstp dword ptr [esi + 0820h]
test eax, eax
je short loc_6c0241
mov byte ptr [esi + 07B5h], 0
mov byte ptr [esi + 0834h], 1
loc_6c0241:
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
pop edi
pop ebx
je near ptr loc_6c036b
mov al, byte ptr [esi + 0614h]
fld dword ptr [esi + 0730h]
fcomp dword ptr ds:[fZero]
and al, 07Fh
mov byte ptr [esi + 0614h], al
mov dl, al
fnstsw ax
test ah, 041h
jp short loc_6c02e5
fld dword ptr [esi + 0734h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6c02e5
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c02e5
fld dword ptr [esi + 0738h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6c02c1
fld dword ptr [esi + 073Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_6c02e5
loc_6c02c1:
mov eax, dword ptr [esi + 063Ch]
fld dword ptr [eax + 02Ch]
fsub dword ptr [ecx + 018h]
fld dword ptr [eax + 02Ch]
fmul dword ptr ds:[unk_858b8c]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_6c036b
jmp short loc_6c0362
loc_6c02e5:
fld dword ptr [esi + 0738h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6c036b
fld dword ptr [esi + 073Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_6c036b
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6c036b
fld dword ptr [esi + 0730h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_6c0344
fld dword ptr [esi + 0734h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6c036b
loc_6c0344:
mov eax, dword ptr [esi + 063Ch]
fld dword ptr [eax + 030h]
fsub dword ptr [ecx + 018h]
fld dword ptr [eax + 030h]
fmul dword ptr ds:[unk_858cc8]
fcompp
fnstsw ax
test ah, 5
jp short loc_6c036b
loc_6c0362:
or dl, 080h
mov byte ptr [esi + 0614h], dl
loc_6c036b:
fld dword ptr [esi + 0820h]
loc_6c0371:
fchs
fstp dword ptr [esi + 0824h]
fld dword ptr [esi + 0820h]
fchs
fstp dword ptr [esi + 0828h]
loc_6c0387:
pop esi
pop ebp
add esp, 010h
ret 8
db 090h
.text ends
end
