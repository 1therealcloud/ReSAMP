.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858b40:byte
extern unk_859b60:byte
public sub_61e8e0
public loc_61e925
public loc_61e92c
public loc_61e94f
public loc_61e967
public loc_61e97f
public loc_61e997
public loc_61e9af
public loc_61ea66
public loc_61eaab
public loc_61eaaf
public loc_61eafe
.text segment byte public use32 'CODE'
sub_61e8e0:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 02Ch]
test ecx, ecx
mov dword ptr [esp + 010h], edi
je short loc_61e92c
test byte ptr [ecx + 02Eh], 1
jne short loc_61e92c
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 010h]
fcomp dword ptr [ecx + 020h]
fnstsw ax
test ah, 041h
jne short loc_61e92c
mov edx, dword ptr [edi + 030h]
test edx, edx
je short loc_61e925
fld dword ptr [edx + 040h]
fcomp dword ptr [ecx + 020h]
fnstsw ax
test ah, 044h
jp short loc_61e925
mov edx, dword ptr [edx + 044h]
push edx
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
loc_61e925:
mov eax, dword ptr [edi + 02Ch]
or byte ptr [eax + 02Eh], 1
loc_61e92c:
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 018h]
push 031h
push eax
xor bl, bl
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov ebp, 4
je short loc_61e94f
or word ptr [eax + 02Eh], bp
mov bl, 1
loc_61e94f:
mov ecx, dword ptr [esi + 018h]
push 032h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_61e967
or word ptr [eax + 02Eh], bp
mov bl, 1
loc_61e967:
mov edx, dword ptr [esi + 018h]
push 033h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_61e97f
or word ptr [eax + 02Eh], bp
mov bl, 1
loc_61e97f:
mov eax, dword ptr [esi + 018h]
push 034h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_61e997
or word ptr [eax + 02Eh], bp
mov bl, 1
loc_61e997:
mov ecx, dword ptr [esi + 018h]
push 035h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_61e9af
or word ptr [eax + 02Eh], bp
mov bl, 1
loc_61e9af:
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
test bl, bl
mov dword ptr [esi + 0538h], 1
je near ptr loc_61eafe
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_61eaaf
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
test edi, edi
je near ptr loc_61eaab
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx edx, ax
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
je short loc_61ea66
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx eax, ax
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_859b60]
fnstsw ax
test ah, 5
jnp short loc_61ea66
mov ecx, edi
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
je short loc_61ea66
mov ecx, edi
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx edx, ax
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_859b60]
fnstsw ax
test ah, 5
jp short loc_61eaab
loc_61ea66:
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 041000000h
push 0
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
or byte ptr [eax + 02Eh], 1
add esp, 010h
push ebp
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov dword ptr [esi + 0538h], ebp
mov esi, dword ptr [esi + 0480h]
test esi, esi
je short loc_61eafe
pop edi
mov dword ptr [esi + 014h], 03F800000h
pop esi
pop ebp
pop ebx
pop ecx
ret 8
loc_61eaab:
mov edi, dword ptr [esp + 010h]
loc_61eaaf:
mov edx, dword ptr [esi + 04D4h]
mov eax, dword ptr [esi + 018h]
push 041000000h
push 3
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
or byte ptr [eax + 02Eh], 1
mov al, byte ptr [edi + 0Fh]
add esp, 010h
cmp al, 6
jne short loc_61eafe
mov eax, dword ptr [esi + 04D4h]
cmp eax, 039h
je short loc_61eafe
cmp eax, 03Ah
je short loc_61eafe
cmp eax, 03Bh
je short loc_61eafe
mov ecx, dword ptr [esi + 018h]
push 041000000h
push 036h
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_61eafe:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
