.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern CVector__Scale:near
extern CVector__Sub:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN5CDoor13ProcessImpactEP8CVehicleR7CVectorS3_S3_:near
extern _ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_:near
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _ZNK8CVehicle17CanDoorsBeDamagedEv:near
extern _eh_handler_6a9d70:near
extern _rand:near
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858ee8:byte
extern unk_8d31cc:byte
public _ZN11CAutomobile19ProcessSwingingDoorEi6eDoors
public loc_6a9e00
public loc_6a9e47
public loc_6a9e9d
public loc_6a9eab
public loc_6a9f57
public loc_6a9fb9
public loc_6aa0fe
public loc_6aa14f
public loc_6aa1b2
public loc_6aa1c3
public loc_6aa1da
.text segment byte public use32 'CODE'
_ZN11CAutomobile19ProcessSwingingDoorEi6eDoors:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6a9d70
push eax
mov dword ptr fs:[0], esp
sub esp, 0F0h
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 0114h]
lea ebp, [esi + 05A0h]
push edi
mov ecx, ebp
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
mov bl, al
mov eax, dword ptr [esp + 0110h]
mov ecx, dword ptr [esi + eax*4 + 0648h]
test ecx, ecx
je near ptr loc_6aa1da
cmp bl, 1
je short loc_6a9e00
cmp bl, 3
je short loc_6a9e00
jae near ptr loc_6aa1da
fld dword ptr [esi + 0D8h]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
jne near ptr loc_6aa1da
cmp edi, 1
jl near ptr loc_6aa1da
mov al, byte ptr [esi + 036h]
shr al, 3
test al, al
je short loc_6a9e00
cmp al, 3
jne near ptr loc_6aa1da
loc_6a9e00:
add ecx, 010h
push 0
push ecx
lea ecx, [esp + 0C0h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
test bl, bl
mov ecx, dword ptr [esp + 0E8h]
mov edx, dword ptr [esp + 0ECh]
mov eax, dword ptr [esp + 0F0h]
mov dword ptr [esp + 0108h], 0
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 030h], eax
je short loc_6a9e47
cmp bl, 2
jne short loc_6a9e9d
loc_6a9e47:
mov ecx, esi
call near ptr _ZNK8CVehicle17CanDoorsBeDamagedEv
test al, al
je short loc_6a9e9d
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 028h]
push ecx
push eax
lea edx, [esp + 024h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
add esp, 0Ch
lea eax, [esp + 01Ch]
push eax
lea ecx, [esi + 08C0h]
push ecx
lea edx, [esi + 08B4h]
push edx
lea eax, [edi + edi*2 + 0B7h]
push esi
lea ecx, [esi + eax*8]
call near ptr _ZN5CDoor13ProcessImpactEP8CVehicleR7CVectorS3_S3_
test al, al
je short loc_6a9e9d
inc bl
movzx ecx, bl
push ecx
push edi
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
loc_6a9e9d:
cmp bl, 1
je short loc_6a9eab
cmp bl, 3
jne near ptr loc_6aa1c3
loc_6a9eab:
mov edx, dword ptr [esp + 0110h]
mov eax, dword ptr [esi + edx*4 + 0648h]
push 0
add eax, 010h
push eax
lea ecx, [esp + 048h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
test edi, edi
mov ecx, dword ptr [esp + 070h]
mov edx, dword ptr [esp + 074h]
mov eax, dword ptr [esp + 078h]
mov byte ptr [esp + 0108h], 1
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
jne short loc_6a9f57
mov cl, byte ptr [esi + 05C0h]
and cl, 0Fh
cmp cl, 1
jne short loc_6a9f57
fld dword ptr [esi + 05C4h]
mov eax, dword ptr [esi + 014h]
fsin
fadd dword ptr ds:[unk_858b1c]
fmul dword ptr ds:[unk_8d31cc]
fld st(0)
fmul dword ptr [eax + 018h]
fld st(1)
fmul dword ptr [eax + 014h]
fxch st(2)
fmul dword ptr [eax + 010h]
fxch st(2)
fmul dword ptr [esi + 048h]
fxch st(1)
fmul dword ptr [esi + 04Ch]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fadd dword ptr [esi + 05CCh]
fstp dword ptr [esi + 05CCh]
loc_6a9f57:
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 01Ch]
push edx
push eax
lea eax, [esp + 09Ch]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
add esp, 0Ch
lea ecx, [esp + 094h]
push ecx
lea edx, [esi + 08C0h]
push edx
lea eax, [esi + 08B4h]
push eax
lea ecx, [edi + edi*2 + 0B7h]
push esi
lea ecx, [esi + ecx*8]
call near ptr _ZN5CDoor7ProcessEP8CVehicleR7CVectorS3_S3_
test al, al
je short loc_6a9fb9
dec bl
movzx edx, bl
push edx
push edi
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 0
lea eax, [edi + 054h]
push eax
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6a9fb9:
lea ecx, [edi + edi*2]
movzx edx, byte ptr [esi + ecx*8 + 05C2h]
fld dword ptr [esi + ecx*8 + 05C4h]
lea eax, [esi + ecx*8]
fstp dword ptr [esp + edx*4 + 010h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push eax
push ecx
push edx
lea ecx, [esp + 04Ch]
call near ptr _ZN7CMatrix9SetRotateEfff
fld dword ptr [esp + 070h]
lea ecx, [esp + 040h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 070h]
fld dword ptr [esp + 074h]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 074h]
fld dword ptr [esp + 078h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 078h]
call near ptr _ZNK7CMatrix8UpdateRWEv
test edi, edi
jne near ptr loc_6aa1b2
cmp byte ptr [esi + 05C3h], 1
jne near ptr loc_6aa1b2
mov eax, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [eax + 018h]
lea ebx, [esi + 044h]
fld dword ptr [ebx + 4]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [ebx]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jne near ptr loc_6aa1b2
push 2
push 010h
mov ecx, esi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
mov edi, eax
push edi
push 05Dh
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEiP7CEntity
mov eax, dword ptr [esi + 0688h]
push 0
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
push 4
push 0
mov ecx, ebp
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
test edi, edi
je near ptr loc_6aa1b2
call near ptr _rand
test al, 1
mov ebp, dword ptr [esi + 014h]
lea ecx, [ebp + 020h]
push ecx
push 03F000000h
je short loc_6aa0fe
lea edx, [esp + 018h]
push edx
call near ptr CVector__Scale
add esp, 0Ch
push eax
push ebp
lea eax, [esp + 090h]
push 03DCCCCCDh
push eax
call near ptr CVector__Scale
add esp, 0Ch
push eax
push ebx
lea ecx, [esp + 0ACh]
push 03ECCCCCDh
push ecx
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea edx, [esp + 0B8h]
push edx
call near ptr CVector__Add
add esp, 0Ch
push eax
lea eax, [esp + 03Ch]
jmp short loc_6aa14f
loc_6aa0fe:
lea edx, [esp + 03Ch]
push edx
call near ptr CVector__Scale
add esp, 0Ch
push eax
push ebp
lea eax, [esp + 0B4h]
push 03DCCCCCDh
push eax
call near ptr CVector__Scale
add esp, 0Ch
push eax
push ebx
lea ecx, [esp + 0ACh]
push 03ECCCCCDh
push ecx
call near ptr CVector__Scale
add esp, 0Ch
push eax
lea edx, [esp + 094h]
push edx
call near ptr CVector__Sub
add esp, 0Ch
push eax
lea eax, [esp + 018h]
loc_6aa14f:
push eax
call near ptr CVector__Add
mov edx, dword ptr [eax]
lea ecx, [edi + 044h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov esi, dword ptr [esi + 014h]
add esp, 0Ch
lea ecx, [esi + 020h]
push ecx
lea edx, [esp + 038h]
push 041200000h
push edx
call near ptr CVector__Scale
add esi, 010h
mov edx, dword ptr [esi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6aa1b2:
lea ecx, [esp + 040h]
mov byte ptr [esp + 0108h], 0
call near ptr _ZN7CMatrixD2Ev
loc_6aa1c3:
lea ecx, [esp + 0B8h]
mov dword ptr [esp + 0108h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_6aa1da:
mov ecx, dword ptr [esp + 0100h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0FCh
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
