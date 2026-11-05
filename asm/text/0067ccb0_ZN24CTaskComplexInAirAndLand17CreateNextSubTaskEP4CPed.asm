.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleFall__ctor:near
extern CTaskSimpleGetUp__ctor:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN15CPedClothesDesc21GetIsWearingBalaclavaEv:near
extern _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:near
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV15CTaskSimpleLand:byte
extern _eh_handler_67ccb0:near
extern fZero:byte
extern unk_858ce8:byte
extern unk_858ef4:byte
extern unk_858f0c:byte
public _ZN24CTaskComplexInAirAndLand17CreateNextSubTaskEP4CPed
public loc_67ccf6
public loc_67cd25
public loc_67cd84
public loc_67cdcc
public loc_67cdd5
public loc_67ce2e
public loc_67ce34
public loc_67ce78
public loc_67ce7a
public loc_67ce7c
public loc_67ced4
public loc_67cf36
public loc_67cfaf
public loc_67d00f
public loc_67d058
public loc_67d09c
public loc_67d0e0
public loc_67d0e2
public loc_67d13c
public loc_67d19b
public loc_67d1c6
public loc_67d1cc
public def_67CCEF
public jpt_67CCEF
public loc_67d1f8
.text segment byte public use32 'CODE'
_ZN24CTaskComplexInAirAndLand17CreateNextSubTaskEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_67ccb0
push eax
mov dword ptr fs:[0], esp
sub esp, 068h
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor ebx, ebx
xor edi, edi
call dword ptr [eax + 010h]
add eax, 0FFFFFF33h
cmp eax, 031h
db 0Fh,087h,0E6h,04h,00h,00h ; ja 0x67d1ce
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x67d1f8]
dd offset loc_67d1f8
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x67d1e8]
dd offset jpt_67CCEF
loc_67ccf6:
cmp byte ptr [esi + 0Dh], bl
je near ptr loc_67cdd5
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [edx + 01Ch]
cmp ecx, ebx
je short loc_67cd25
or byte ptr [ecx + 02Eh], 4
push ebx
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
mov dword ptr [ecx + 01Ch], 0C1000000h
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 8]
mov dword ptr [eax + 01Ch], ebx
loc_67cd25:
mov ecx, dword ptr [esp + 088h]
fld dword ptr [ecx + 04Ch]
push 014h
fcomp dword ptr ds:[unk_858ef4]
fnstsw ax
test ah, 5
jp short loc_67cd84
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 088h], esi
cmp esi, ebx
mov dword ptr [esp + 080h], ebx
je short loc_67cdcc
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dl, byte ptr [esi + 010h]
and dl, 0FCh
or dl, 4
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], 01Ah
mov byte ptr [esi + 010h], dl
mov edi, esi
jmp near ptr def_67CCEF
loc_67cd84:
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 088h], esi
cmp esi, ebx
mov dword ptr [esp + 080h], 1
je short loc_67cdcc
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 010h]
and al, 0FEh
or al, 6
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
mov byte ptr [esi + 010h], al
mov edi, esi
jmp near ptr def_67CCEF
loc_67cdcc:
xor esi, esi
mov edi, esi
jmp near ptr def_67CCEF
loc_67cdd5:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax + 01Ch]
cmp ecx, ebx
je near ptr loc_67cf36
cmp word ptr [ecx + 02Ch], 078h
jne near ptr loc_67cf36
fld dword ptr [eax + 020h]
fcomp dword ptr ds:[unk_858f0c]
fnstsw ax
test ah, 5
jp short loc_67ce34
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov dword ptr [esp + 080h], 2
je short loc_67ce2e
push 02BCh
push ebx
push 01Ah
mov ecx, eax
call near ptr CTaskSimpleFall__ctor
mov edi, eax
jmp short loc_67ce7c
loc_67ce2e:
xor eax, eax
mov edi, eax
jmp short loc_67ce7c
loc_67ce34:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 080h], 3
je short loc_67ce78
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esi + 010h]
and cl, 0FCh
or cl, 4
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], 07Bh
mov byte ptr [esi + 010h], cl
jmp short loc_67ce7a
loc_67ce78:
xor esi, esi
loc_67ce7a:
mov edi, esi
loc_67ce7c:
mov esi, dword ptr [esp + 088h]
push ebx
push ebx
push ebx
push ebx
push 03F800000h
push ebx
or ebp, 0FFFFFFFFh
push 03Bh
lea ecx, [esi + 0138h]
mov dword ptr [esp + 09Ch], ebp
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
mov eax, dword ptr [esi + 0480h]
cmp eax, ebx
je near ptr def_67CCEF
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 088h], 042700000h
call near ptr _ZN15CPedClothesDesc21GetIsWearingBalaclavaEv
test al, al
je short loc_67ced4
mov dword ptr [esp + 088h], 042960000h
loc_67ced4:
mov eax, dword ptr [esp + 088h]
lea edx, [esp + 014h]
push edx
push ebp
push eax
push esi
lea ecx, [esp + 030h]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
lea ecx, [esp + 020h]
push ebx
push ecx
mov dword ptr [esp + 088h], 4
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 020h]
mov dword ptr [esp + 080h], ebp
call near ptr _ZN16CEventSoundQuietD2Ev
jmp near ptr def_67CCEF
loc_67cf36:
mov ebp, dword ptr [esp + 088h]
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_67d09c
mov ecx, ebp
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edx, dword ptr [esi + 8]
mov edi, eax
mov eax, dword ptr [edx + 01Ch]
cmp eax, ebx
je short loc_67cfaf
cmp word ptr [eax + 02Ch], 9
jne short loc_67cfaf
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 080h], 5
je near ptr loc_67d0e0
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 010h]
and al, 0FCh
or al, 4
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], 0Ah
mov byte ptr [esi + 010h], al
jmp near ptr loc_67d0e2
loc_67cfaf:
mov eax, dword ptr [ebp + 0480h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[unk_858ce8]
fnstsw ax
test ah, 041h
jne near ptr loc_67d058
cmp edi, ebx
je near ptr loc_67d058
mov ecx, edi
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx ecx, ax
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_67d00f
mov ecx, edi
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx edx, ax
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_67d058
loc_67d00f:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 080h], 6
je near ptr loc_67d0e0
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 010h]
and al, 0FCh
or al, 4
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], 077h
mov byte ptr [esi + 010h], al
jmp near ptr loc_67d0e2
loc_67d058:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 080h], 7
je short loc_67d0e0
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esi + 010h]
and cl, 0FCh
or cl, 4
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], 07Ah
mov byte ptr [esi + 010h], cl
jmp short loc_67d0e2
loc_67d09c:
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
cmp esi, ebx
mov dword ptr [esp + 080h], 8
je short loc_67d0e0
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dl, byte ptr [esi + 010h]
and dl, 0FCh
or dl, 4
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], 07Ah
mov byte ptr [esi + 010h], dl
jmp short loc_67d0e2
loc_67d0e0:
xor esi, esi
loc_67d0e2:
push ebx
push ebx
push ebx
push ebx
push 03F800000h
mov edi, esi
mov esi, dword ptr [esp + 09Ch]
push ebx
or ebp, 0FFFFFFFFh
push 03Ah
lea ecx, [esi + 0138h]
mov dword ptr [esp + 09Ch], ebp
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
mov eax, dword ptr [esi + 0480h]
cmp eax, ebx
je near ptr def_67CCEF
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 088h], 0425C0000h
call near ptr _ZN15CPedClothesDesc21GetIsWearingBalaclavaEv
test al, al
je short loc_67d13c
mov dword ptr [esp + 088h], 0428C0000h
loc_67d13c:
mov ecx, dword ptr [esp + 088h]
lea eax, [esp + 014h]
push eax
push ebp
push ecx
push esi
lea ecx, [esp + 05Ch]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
lea edx, [esp + 04Ch]
push ebx
push edx
mov dword ptr [esp + 088h], 9
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 080h], ebp
call near ptr _ZN16CEventSoundQuietD2Ev
jmp short def_67CCEF
loc_67d19b:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 088h], eax
cmp eax, ebx
mov dword ptr [esp + 080h], 0Ah
je short loc_67d1c6
mov ecx, eax
call near ptr CTaskSimpleGetUp__ctor
mov edi, eax
jmp short def_67CCEF
loc_67d1c6:
xor eax, eax
mov edi, eax
jmp short def_67CCEF
loc_67d1cc:
xor edi, edi
def_67CCEF:
mov ecx, dword ptr [esp + 078h]
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 074h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_67CCEF:
dd offset loc_67d1cc
dd offset loc_67d19b
dd offset loc_67ccf6
dd offset def_67CCEF
loc_67d1f8:
db 00h,03h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,02h,00h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,00h,090h,090h,090h,090h,090h,090h
.text ends
end
