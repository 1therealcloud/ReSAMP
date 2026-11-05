.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN6CStats23UpdateStatsWhenSwimmingEbb:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern _max:near
extern _max_0:near
extern dummy_4CEB70:near
extern fOne:byte
extern fZero:byte
extern sub_4d67e0:near
extern sub_60a820:near
extern sub_6803a0:near
extern unk_858b18:byte
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_8595ec:byte
extern unk_862cd0:byte
extern unk_8708b8:byte
extern unk_8708bc:byte
extern unk_8d2fc4:byte
public _ZN15CTaskSimpleSwim16ProcessSwimAnimsEP4CPed
public loc_689a38
public loc_689a4b
public loc_689a8d
public loc_689abf
public loc_689ac8
public loc_689acd
public loc_689ad0
public loc_689afb
public loc_689afe
public loc_689b1a
public loc_689b53
public loc_689b7a
public loc_689b9f
public loc_689bab
public loc_689bd5
public loc_689c3b
public loc_689c6f
public loc_689c78
public loc_689c7d
public loc_689c80
public loc_689caf
public loc_689cb2
public loc_689cca
public loc_689cd5
public loc_689d30
public loc_689d58
public loc_689d8e
public loc_689da1
public loc_689db5
public loc_689dfa
public loc_689e09
public loc_689e54
public loc_689e6f
public loc_689eca
public loc_689ee0
public loc_689f18
public loc_689f20
public loc_689f57
public loc_689f6f
public loc_689f7b
public loc_689fa3
public loc_689fd6
public loc_68a009
public loc_68a031
public loc_68a074
public loc_68a0aa
public loc_68a0d1
public loc_68a0e9
public loc_68a106
public loc_68a123
public loc_68a13b
public loc_68a153
public loc_68a16b
public loc_68a172
public loc_68a193
public loc_68a1af
public loc_68a1b8
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim16ProcessSwimAnimsEP4CPed:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 018h]
push edi
push 0Eh
push eax
mov edi, ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
mov al, byte ptr [edi + 8]
add esp, 8
test al, al
mov ebx, 1
jne near ptr loc_689b1a
test ecx, ecx
jne short loc_689a38
push 041000000h
push 0Eh
push ecx
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov ecx, eax
add esp, 010h
test ecx, ecx
je short loc_689a4b
loc_689a38:
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_689a4b
mov byte ptr [edi + 8], bl
loc_689a4b:
mov edx, dword ptr [esi + 018h]
push 0C1000000h
push 010h
push edx
call near ptr sub_4d67e0
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05B8h]
add esp, 0Ch
test ecx, ecx
je short loc_689a8d
call near ptr _ZN10FxSystem_c4KillEv
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov dword ptr [ecx + esi*1 + 05B8h], 0
loc_689a8d:
mov ecx, esi
mov dword ptr [esp + 014h], 0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_689b53
cmp word ptr [edi + 0Ah], 0
jne near ptr loc_689b53
mov eax, dword ptr [esi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_689ac8
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_689abf:
test eax, eax
je short loc_689acd
add eax, 030h
jmp short loc_689ad0
loc_689ac8:
lea ecx, [eax + 030h]
jmp short loc_689abf
loc_689acd:
lea eax, [esi + 4]
loc_689ad0:
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr [ecx + 4]
push 0
push ebx
lea ebp, [esp + 01Ch]
push ebp
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_689b53
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_689afb
add eax, 030h
jmp short loc_689afe
loc_689afb:
lea eax, [esi + 4]
loc_689afe:
fld dword ptr [esp + 014h]
fsub dword ptr ds:[unk_858ca0]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 041h
jne short loc_689b53
mov word ptr [edi + 0Ah], 4
jmp short loc_689b53
loc_689b1a:
test ecx, ecx
je short loc_689b53
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_689b53
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_689b53
mov eax, dword ptr [esi + 018h]
push 041000000h
push 0Eh
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_689b53:
mov al, byte ptr [edi + 9]
test al, al
jne short loc_689bab
mov ecx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
jne short loc_689b7a
push 047h
call near ptr _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId
push eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
add esp, 8
loc_689b7a:
mov dl, byte ptr [eax + 010h]
mov ecx, eax
sub ecx, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar ecx, 5
db 03Ah,0D3h ; cmp dl, bl
je short loc_689b9f
add ecx, 063E7h
push 8
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_689bab
loc_689b9f:
push ecx
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [edi + 9], bl
loc_689bab:
mov al, byte ptr [edi + 8]
test al, al
db 0Fh,084h,0F9h,05h,00h,00h ; je 0x68a1af
mov al, byte ptr [edi + 9]
test al, al
db 0Fh,084h,0EEh,05h,00h,00h ; je 0x68a1af
movsx eax, word ptr [edi + 0Ah]
cmp eax, 5
db 0Fh,087h,0A4h,05h,00h,00h ; ja 0x68a172
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x68a1b8]
dd offset loc_68a1b8
loc_689bd5:
mov eax, dword ptr [edi + 0Ch]
cmp eax, 013Ch
jne short loc_689c3b
mov edx, dword ptr [esi + 018h]
push eax
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je near ptr loc_689cca
fld dword ptr [eax + 028h]
fadd dword ptr [eax + 020h]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_8708bc]
fcompp
fnstsw ax
test ah, 041h
jp near ptr loc_68a172
mov ecx, dword ptr [esi + 018h]
push 041000000h
push 080h
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
or byte ptr [eax + 02Eh], 8
mov dword ptr [edi + 0Ch], 080h
jmp near ptr loc_68a172
loc_689c3b:
cmp eax, 080h
jne near ptr loc_689cd5
mov edx, dword ptr [esi + 018h]
push eax
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_689cca
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 014h], 0
lea edx, [eax + 030h]
jne short loc_689c78
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_689c6f:
test eax, eax
je short loc_689c7d
add eax, 030h
jmp short loc_689c80
loc_689c78:
lea ecx, [eax + 030h]
jmp short loc_689c6f
loc_689c7d:
lea eax, [esi + 4]
loc_689c80:
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr [ecx + 4]
push 0
push ebx
lea ebx, [esp + 01Ch]
push ebx
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je near ptr loc_68a172
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_689caf
add eax, 030h
jmp short loc_689cb2
loc_689caf:
lea eax, [esi + 4]
loc_689cb2:
fld dword ptr [eax + 8]
fadd dword ptr ds:[unk_858b8c]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_68a172
loc_689cca:
mov word ptr [edi + 0Ah], 0
jmp near ptr loc_68a172
loc_689cd5:
mov eax, dword ptr [esi + 018h]
push 041000000h
push 013Ch
push 047h
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
fld dword ptr ds:[unk_8708b8]
mov dword ptr [edi + 0Ch], 013Ch
fdiv dword ptr [esi + 08Ch]
push ebx
lea ecx, [edi + 04Ch]
push ecx
lea edx, [edi + 048h]
push edx
lea eax, [edi + 03Ch]
push eax
push esi
fstp dword ptr [esi + 04Ch]
call near ptr sub_6803a0
add esp, 024h
test eax, eax
lea ecx, [edi + 038h]
mov dword ptr [ecx], eax
je near ptr loc_68a172
push ecx
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
jmp near ptr loc_68a172
loc_689d30:
mov eax, dword ptr [edi + 0Ch]
mov ebp, 0139h
cmp eax, ebp
je short loc_689d58
mov ecx, dword ptr [esi + 018h]
push 041000000h
push ebp
push 047h
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [edi + 0Ch], ebp
jmp near ptr loc_68a172
loc_689d58:
mov edx, dword ptr [esi + 018h]
push ebp
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je near ptr loc_689cca
fld dword ptr [eax + 020h]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fcompp
fnstsw ax
test ah, 044h
jp near ptr loc_68a172
mov word ptr [edi + 0Ah], 4
jmp near ptr loc_68a172
loc_689d8e:
mov eax, dword ptr [edi + 0Ch]
mov ebx, 013Ah
cmp eax, ebx
je short loc_689da1
cmp eax, 013Bh
jne short loc_689db5
loc_689da1:
fld dword ptr [edi + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_689e6f
loc_689db5:
mov ecx, dword ptr [esi + 018h]
push ebx
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
jne short loc_689e09
mov edx, dword ptr [esi + 018h]
push 0447A0000h
push ebx
push 047h
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov eax, dword ptr [edi + 0Ch]
add esp, 010h
cmp eax, 0Eh
je short loc_689dfa
cmp eax, 0BFh
je short loc_689dfa
mov dword ptr [edi + 034h], 0BF800000h
mov dword ptr [edi + 0Ch], ebx
jmp near ptr loc_68a172
loc_689dfa:
mov dword ptr [edi + 034h], 0C0000000h
mov dword ptr [edi + 0Ch], ebx
jmp near ptr loc_68a172
loc_689e09:
fld dword ptr [edi + 034h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp near ptr loc_68a172
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_862cd0]
fnstsw ax
test ah, 1
jne near ptr loc_68a172
fld dword ptr [edi + 034h]
fcomp dword ptr ds:[unk_858b18]
fnstsw ax
test ah, 041h
jp short loc_689e54
mov dword ptr [edi + 024h], 03FB2B8C3h
mov dword ptr [edi + 034h], 0
jmp near ptr loc_68a172
loc_689e54:
fld dword ptr ds:[unk_8d2fc4]
mov dword ptr [edi + 034h], 0
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [edi + 024h]
jmp near ptr loc_68a172
loc_689e6f:
mov eax, dword ptr [esi + 0480h]
test eax, eax
je near ptr loc_689f20
push 3
mov ecx, esi
call near ptr sub_60a820
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne near ptr loc_689f20
mov eax, dword ptr [esi + 018h]
push ebx
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebp, eax
add esp, 8
test ebp, ebp
je short loc_689eca
fld dword ptr [ebp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_689eca
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_689ee0
loc_689eca:
mov ecx, dword ptr [esi + 018h]
push 040800000h
push ebx
push 047h
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ebp, eax
loc_689ee0:
fld dword ptr [ebp + 020h]
mov edx, dword ptr [ebp + 014h]
fld dword ptr [edx + 010h]
fcompp
fnstsw ax
test ah, 044h
jp short loc_689f18
push 0
mov ecx, ebp
call near ptr dummy_4CEB70
push 3
mov ecx, esi
call near ptr sub_60a820
push ecx
fstp dword ptr [esp]
push 03F333333h
call near ptr _max_0
fstp dword ptr [ebp + 024h]
add esp, 8
loc_689f18:
mov dword ptr [edi + 0Ch], ebx
jmp near ptr loc_68a172
loc_689f20:
mov eax, dword ptr [esi + 018h]
push 013Bh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_689f57
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_689f57
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_689f6f
loc_689f57:
mov ecx, dword ptr [esi + 018h]
push 040800000h
push 013Bh
push 047h
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_689f6f:
mov dword ptr [edi + 0Ch], 013Bh
jmp near ptr loc_68a172
loc_689f7b:
mov eax, dword ptr [edi + 0Ch]
mov ebp, 0137h
cmp eax, ebp
je short loc_689fa3
mov edx, dword ptr [esi + 018h]
push 040000000h
push ebp
push 047h
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [edi + 0Ch], ebp
jmp near ptr loc_68a172
loc_689fa3:
mov eax, dword ptr [esi + 018h]
push ebp
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebp, eax
add esp, 8
test ebp, ebp
je near ptr loc_689cca
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_689fd6
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 014h]
fstp dword ptr [ebp + 024h]
jmp near ptr loc_68a172
loc_689fd6:
fld dword ptr [edi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_68a172
fld dword ptr [edi + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp near ptr loc_68a172
mov edx, dword ptr [edi + 010h]
mov dword ptr [ebp + 024h], edx
jmp near ptr loc_68a172
loc_68a009:
mov eax, dword ptr [edi + 0Ch]
mov ebp, 0138h
cmp eax, ebp
je short loc_68a031
mov eax, dword ptr [esi + 018h]
push 040000000h
push ebp
push 047h
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [edi + 0Ch], ebp
jmp near ptr loc_68a172
loc_68a031:
mov ecx, dword ptr [esi + 018h]
push ebp
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebp, eax
add esp, 8
test ebp, ebp
je near ptr loc_689cca
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_68a074
push 2
mov ecx, esi
call near ptr sub_60a820
push ecx
fstp dword ptr [esp]
push 03F800000h
call near ptr _max_0
fstp dword ptr [ebp + 024h]
add esp, 8
jmp near ptr loc_68a172
loc_68a074:
fld dword ptr [edi + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne near ptr loc_68a172
fld dword ptr [edi + 010h]
push ecx
fsub dword ptr ds:[fOne]
fstp dword ptr [esp]
push 03FC00000h
call near ptr _max
fstp dword ptr [ebp + 024h]
add esp, 8
jmp near ptr loc_68a172
loc_68a0aa:
cmp dword ptr [edi + 0Ch], 0Eh
je near ptr loc_68a172
mov edx, dword ptr [esi + 018h]
push 0137h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov ebp, 0BF800000h
je short loc_68a0d1
mov dword ptr [eax + 01Ch], ebp
loc_68a0d1:
mov eax, dword ptr [esi + 018h]
push 0138h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_68a0e9
mov dword ptr [eax + 01Ch], ebp
loc_68a0e9:
mov ecx, dword ptr [esi + 018h]
push 0139h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov ebx, 0C0800000h
je short loc_68a106
mov dword ptr [eax + 01Ch], ebx
loc_68a106:
mov edx, dword ptr [esi + 018h]
push 013Ah
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov ebp, 0C0000000h
je short loc_68a123
mov dword ptr [eax + 01Ch], ebp
loc_68a123:
mov eax, dword ptr [esi + 018h]
push 013Bh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_68a13b
mov dword ptr [eax + 01Ch], ebp
loc_68a13b:
mov ecx, dword ptr [esi + 018h]
push 013Ch
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_68a153
mov dword ptr [eax + 01Ch], ebx
loc_68a153:
mov edx, dword ptr [esi + 018h]
push 080h
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_68a16b
mov dword ptr [eax + 01Ch], ebx
loc_68a16b:
mov dword ptr [edi + 0Ch], 0Eh
loc_68a172:
mov esi, dword ptr [esi + 0480h]
test esi, esi
je short loc_68a1af
fld dword ptr [esi + 014h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
je short loc_68a193
cmp word ptr [edi + 0Ah], 4
jne short loc_68a1af
loc_68a193:
mov di, word ptr [edi + 0Ah]
cmp di, 2
sete al
cmp di, 4
sete cl
push eax
push ecx
call near ptr _ZN6CStats23UpdateStatsWhenSwimmingEbb
add esp, 8
loc_68a1af:
pop edi
pop esi
pop ebp
pop ebx
ret 4
mov edi, edi
loc_68a1b8:
dd offset loc_68a0aa
dd offset loc_689f7b
dd offset loc_68a009
dd offset loc_689d30
dd offset loc_689d8e
dd offset loc_689bd5
.text ends
end
