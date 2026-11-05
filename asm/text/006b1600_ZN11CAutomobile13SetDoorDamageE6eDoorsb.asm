.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN5CDoor4OpenEf:near
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _ZNK8CVehicle17CanDoorsBeDamagedEv:near
extern _eh_handler_6b1600:near
extern fZero:byte
extern sub_6c26f0:near
public _ZN11CAutomobile13SetDoorDamageE6eDoorsb
public loc_6b1689
public loc_6b168e
public loc_6b16cc
public loc_6b16d3
public loc_6b16e2
public loc_6b171b
public loc_6b17e5
public loc_6b1810
public loc_6b1819
public loc_6b181b
public loc_6b1821
public loc_6b1834
public loc_6b183e
public loc_6b1866
.text segment byte public use32 'CODE'
_ZN11CAutomobile13SetDoorDamageE6eDoorsb:
push -1
push offset _eh_handler_6b1600
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 078h]
mov esi, ecx
lea ecx, [esi + 05A0h]
push edi
mov dword ptr [esp + 014h], ecx
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
push edi
mov bl, al
call near ptr sub_6c26f0
mov ebp, eax
mov eax, dword ptr [esi + ebp*4 + 0648h]
add esp, 4
test eax, eax
je near ptr loc_6b1866
mov ecx, esi
call near ptr _ZNK8CVehicle17CanDoorsBeDamagedEv
test al, al
jne short loc_6b1689
cmp bl, 2
jbe short loc_6b1689
test edi, edi
je short loc_6b1689
cmp edi, 1
je short loc_6b168e
lea eax, [edi + edi*2 + 0B7h]
push 0
lea ecx, [esi + eax*8]
call near ptr _ZN5CDoor4OpenEf
mov ecx, dword ptr [esp + 010h]
push 2
push edi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
jmp near ptr loc_6b1866
loc_6b1689:
cmp edi, 1
jne short loc_6b16e2
loc_6b168e:
mov ecx, dword ptr [esi + 0384h]
mov al, byte ptr [ecx + 0CCh]
test al, al
jns short loc_6b16e2
cmp bl, 1
jne short loc_6b16cc
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 05Ch]
mov ecx, ebp
mov ebx, 1
shl ebx, cl
and ebx, dword ptr [eax + 0310h]
neg ebx
sbb bl, bl
and bl, 0FEh
add bl, 4
jmp short loc_6b16d3
loc_6b16cc:
cmp bl, 3
jne short loc_6b16d3
mov bl, 4
loc_6b16d3:
movzx ecx, bl
push ecx
mov ecx, dword ptr [esp + 014h]
push 1
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
loc_6b16e2:
cmp bl, 2
jne near ptr loc_6b17e5
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 05Ch]
mov ecx, ebp
mov edx, 1
shl edx, cl
test dword ptr [eax + 0310h], edx
je short loc_6b171b
mov eax, dword ptr [esi + ebp*4 + 0648h]
push 2
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
loc_6b171b:
lea ecx, [edi + edi*2]
fld dword ptr [esi + ecx*8 + 05C8h]
lea ecx, [esi + ecx*8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_6b1866
xor eax, eax
mov dword ptr [ecx + 05C4h], eax
mov dword ptr [ecx + 05C8h], eax
mov dword ptr [ecx + 05CCh], eax
mov edx, dword ptr [esi + ebp*4 + 0648h]
push eax
add edx, 010h
push edx
lea ecx, [esp + 028h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov ecx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 058h]
push 0
push 0
mov dword ptr [esp + 020h], ecx
push 0
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 07Ch], 0
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 028h], edx
call near ptr _ZN7CMatrix9SetRotateEfff
fld dword ptr [esp + 050h]
fadd dword ptr [esp + 014h]
lea ecx, [esp + 020h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 058h]
call near ptr _ZNK7CMatrix8UpdateRWEv
push 0
add edi, 054h
push edi
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
lea ecx, [esp + 020h]
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp near ptr loc_6b1866
loc_6b17e5:
cmp bl, 4
jne short loc_6b1834
mov al, byte ptr [esp + 07Ch]
test al, al
jne short loc_6b1821
test edi, edi
mov ecx, esi
jne short loc_6b1810
push 3
push ebp
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
push eax
push 05Dh
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity
jmp short loc_6b1821
loc_6b1810:
cmp edi, 1
jne short loc_6b1819
push 4
jmp short loc_6b181b
loc_6b1819:
push 2
loc_6b181b:
push ebp
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
loc_6b1821:
mov eax, dword ptr [esi + ebp*4 + 0648h]
push 0
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
jmp short loc_6b1866
loc_6b1834:
cmp bl, 1
je short loc_6b183e
cmp bl, 3
jne short loc_6b1866
loc_6b183e:
mov ecx, dword ptr [esi + ebp*4 + 0648h]
push 0400h
push offset _ZN17CVehicleModelInfo15SetAtomicFlagCBEP8RwObjectPv
push ecx
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
add esp, 0Ch
test edi, edi
jne short loc_6b1866
mov dword ptr [esi + 05CCh], 03E4CCCCDh
loc_6b1866:
mov ecx, dword ptr [esp + 068h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 064h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
