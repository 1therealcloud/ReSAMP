.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale:near
extern _ZN14CDamageManager14SetWheelStatusEij:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZNK14CDamageManager14GetWheelStatusEi:near
extern randomf:near
extern unk_8d3168:byte
public _ZN11CAutomobile9BurstTyreEhb
public loc_6a32f5
public loc_6a32f9
public loc_6a32fd
public loc_6a3301
public loc_6a3303
public loc_6a3359
public loc_6a341a
public loc_6a3425
public loc_6a3430
.text segment byte public use32 'CODE'
_ZN11CAutomobile9BurstTyreEhb:
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
cmp word ptr [esi + 022h], 01B0h
push edi
db 0Fh,084h,061h,01h,00h,00h ; je 0x6a3425
mov al, byte ptr [esi + 042Bh]
test al, al
db 0Fh,088h,053h,01h,00h,00h ; js 0x6a3425
test dword ptr [esi + 040h], 020000000h
db 0Fh,085h,046h,01h,00h,00h ; jne 0x6a3425
mov al, byte ptr [esp + 01Ch]
movzx ecx, al
add ecx, -0Dh
cmp ecx, 3
db 077h,015h ; ja 0x6a3303
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6a3430]
dd offset loc_6a3430
loc_6a32f5:
xor al, al
jmp short loc_6a3303
loc_6a32f9:
mov al, 1
jmp short loc_6a3303
loc_6a32fd:
mov al, 2
jmp short loc_6a3303
loc_6a3301:
mov al, 3
loc_6a3303:
movzx edi, al
lea ebx, [esi + 05A0h]
push edi
mov ecx, ebx
call near ptr _ZNK14CDamageManager14GetWheelStatusEi
test eax, eax
jne near ptr loc_6a3425
push 1
push edi
mov ecx, ebx
call near ptr _ZN14CDamageManager14SetWheelStatusEij
push 03F800000h
push 081h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
push 0
push 05Ah
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 010h
jne short loc_6a3359
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_6a3359:
mov al, byte ptr [esp + 020h]
test al, al
je near ptr loc_6a341a
mov eax, dword ptr [esi + 014h]
fld dword ptr ds:[unk_8d3168]
mov ecx, dword ptr ds:[unk_8d3168]
fchs
push eax
push ecx
push ecx
fstp dword ptr [esp]
call near ptr randomf
fmul dword ptr [esi + 08Ch]
add esp, 4
lea edx, [esp + 014h]
fstp dword ptr [esp]
push edx
call near ptr CVector__Scale
mov edx, dword ptr [eax]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
fld dword ptr ds:[unk_8d3168]
mov edi, dword ptr [esi + 014h]
fchs
mov ecx, dword ptr ds:[unk_8d3168]
push edi
push ecx
push ecx
fstp dword ptr [esp]
call near ptr randomf
fmul dword ptr [esi + 090h]
add esp, 4
lea edx, [esp + 014h]
fstp dword ptr [esp]
push edx
call near ptr CVector__Scale
add edi, 010h
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
mov byte ptr [esi + 0B8h], 0
loc_6a341a:
mov al, 1
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 8
loc_6a3425:
pop edi
pop esi
xor al, al
pop ebx
add esp, 0Ch
ret 8
loc_6a3430:
dd offset loc_6a32f5
dd offset loc_6a32fd
dd offset loc_6a32f9
dd offset loc_6a3301
.text ends
end
