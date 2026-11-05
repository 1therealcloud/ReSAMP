.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19GetEventGlobalGroupv:near
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:near
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv:near
extern _ZN17CVehicleModelInfo17ClearAtomicFlagCBEP8RwObjectPv:near
extern _ZN5CDoor4OpenEf:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK5CDoor8IsClosedEv:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6f6370:near
extern fZero:byte
public _ZN6CTrain8OpenDoorEP4CPedi6eDoorsfb
public loc_6f63b3
public loc_6f6451
public loc_6f64ea
public loc_6f64fa
public loc_6f6552
public loc_6f6576
public loc_6f65cd
public loc_6f6607
public loc_6f6626
.text segment byte public use32 'CODE'
_ZN6CTrain8OpenDoorEP4CPedi6eDoorsfb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6f6370
push eax
mov dword ptr fs:[0], esp
sub esp, 098h
push esi
mov esi, dword ptr [esp + 0B4h]
cmp esi, 2
push edi
mov edi, ecx
je near ptr loc_6f64ea
cmp esi, 3
jne near ptr loc_6f6626
mov dword ptr [esp + 0B4h], 2
loc_6f63b3:
mov eax, dword ptr [esp + 0B4h]
mov eax, dword ptr [edi + eax*4 + 0668h]
test eax, eax
je near ptr loc_6f6626
push ebx
push ebp
push 0
add eax, 010h
push eax
lea ecx, [esp + 03Ch]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 068h]
mov eax, dword ptr [esp + 06Ch]
mov dword ptr [esp + 010h], ecx
lea ecx, [esi + esi*2]
lea esi, [edi + ecx*8]
lea ebp, [esi + 05D8h]
mov ecx, ebp
mov dword ptr [esp + 0B0h], 0
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
xor bl, bl
call near ptr _ZNK5CDoor8IsClosedEv
test al, al
je short loc_6f6451
mov edx, dword ptr [esp + 0BCh]
mov eax, dword ptr [edi + edx*4 + 0668h]
push 0400h
push offset _ZN17CVehicleModelInfo17ClearAtomicFlagCBEP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
mov bl, 1
loc_6f6451:
mov ecx, dword ptr [esp + 0C4h]
push ecx
mov ecx, ebp
call near ptr _ZN5CDoor4OpenEf
test bl, bl
je near ptr loc_6f64fa
fld dword ptr [esi + 05DCh]
fcomp dword ptr [esi + 05E4h]
fnstsw ax
test ah, 044h
jnp near ptr loc_6f6576
mov edx, dword ptr [esp + 0BCh]
mov eax, dword ptr [edi + edx*4 + 0668h]
push 0400h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push eax
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 0C4h]
add esp, 0Ch
test eax, eax
je near ptr loc_6f6576
lea ecx, [esp + 01Ch]
push ecx
push -1
push 042700000h
push eax
lea ecx, [esp + 08Ch]
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
mov byte ptr [esp + 0B0h], 1
jmp short loc_6f6552
loc_6f64ea:
mov dword ptr [esp + 0B4h], 1
jmp near ptr loc_6f63b3
loc_6f64fa:
fld dword ptr [esp + 0C4h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6f6576
mov eax, dword ptr [esp + 0B8h]
test eax, eax
je short loc_6f6576
lea ecx, [esp + 01Ch]
push ecx
push -1
push 042F00000h
push eax
lea ecx, [esp + 08Ch]
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
mov byte ptr [esp + 0B0h], 2
loc_6f6552:
lea edx, [esp + 07Ch]
push 0
push edx
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 07Ch]
mov byte ptr [esp + 0B0h], 0
call near ptr _ZN16CEventSoundQuietD2Ev
loc_6f6576:
cmp word ptr [edi + 022h], 023Ah
je short loc_6f65cd
movzx eax, byte ptr [esi + 05E2h]
fld dword ptr [esi + 05E4h]
fstp dword ptr [esp + eax*4 + 028h]
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
push ecx
push edx
push eax
lea ecx, [esp + 040h]
call near ptr _ZN7CMatrix9SetRotateEfff
fld dword ptr [esp + 064h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 068h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 068h]
fld dword ptr [esp + 06Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 06Ch]
jmp short loc_6f6607
loc_6f65cd:
fld dword ptr [esi + 05DCh]
mov ecx, dword ptr [esp + 018h]
fld dword ptr [esi + 05DCh]
mov eax, dword ptr [esp + 010h]
fld dword ptr [ebp]
push ecx
fsub st(0), st(1)
lea ecx, [esp + 038h]
fmul dword ptr [esp + 0C8h]
fadd st(0), st(2)
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
push edx
fstp st(0)
push eax
fstp st(0)
call near ptr _ZN7CMatrix12SetTranslateEfff
loc_6f6607:
lea ecx, [esp + 034h]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 034h]
mov dword ptr [esp + 0B0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
pop ebp
pop ebx
loc_6f6626:
mov ecx, dword ptr [esp + 0A0h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 0A4h
ret 014h
db 090h
.text ends
end
