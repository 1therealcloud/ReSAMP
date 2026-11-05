.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming21RequestVehicleUpgradeEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CAutomobile13SetDoorDamageE6eDoorsb:near
extern _ZN11CAutomobile14SetPanelDamageE7ePanelsb:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN14CDamageManager14SetPanelStatusEij:near
extern _ZN14CDamageManager14SetWheelStatusEij:near
extern _ZN8CVehicle20RemoveVehicleUpgradeEi:near
extern _ZN8CVehicle22SetupUpgradesAfterLoadEv:near
extern unk_a97258:byte
extern unk_a97274:byte
extern unk_a97292:byte
public _ZN9CShopping18RestoreVehicleModsEv
public loc_49b3e0
public loc_49b3f4
public loc_49b411
public loc_49b435
public loc_49b44a
public loc_49b473
public loc_49b48a
public loc_49b4aa
public loc_49b4ca
public loc_49b4ea
public loc_49b50a
public loc_49b532
public loc_49b556
public loc_49b573
public loc_49b58e
public loc_49b595
public loc_49b59f
public loc_49b5a4
public loc_49b5c8
.text segment byte public use32 'CODE'
_ZN9CShopping18RestoreVehicleModsEv:
push ebx
push esi
push edi
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov esi, eax
add esp, 8
mov edi, offset unk_a97274
lea ebx, [esi + 043Ah]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_49b3e0:
mov ax, word ptr [ebx]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_49b3f4
movsx eax, ax
push eax
mov ecx, esi
call near ptr _ZN8CVehicle20RemoveVehicleUpgradeEi
loc_49b3f4:
mov cx, word ptr [edi]
mov word ptr [ebx], cx
mov ax, word ptr [edi]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_49b411
movsx edx, ax
push 0Ah
push edx
call near ptr _ZN10CStreaming21RequestVehicleUpgradeEii
add esp, 8
loc_49b411:
add edi, 2
add ebx, 2
cmp edi, offset unk_a97292
jl short loc_49b3e0
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
mov ecx, esi
call near ptr _ZN8CVehicle22SetupUpgradesAfterLoadEv
mov edi, offset unk_a97274
loc_49b435:
mov ax, word ptr [edi]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_49b44a
movsx eax, ax
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
loc_49b44a:
add edi, 2
cmp edi, offset unk_a97292
jl short loc_49b435
mov eax, dword ptr [esi + 0590h]
test eax, eax
db 0Fh,085h,03Ch,01h,00h,00h ; jne 0x49b59f
push ebp
mov edi, offset unk_a97258
mov ebx, 0FFFFFFFEh
mov ebp, 019h
loc_49b473:
cmp ebx, 0Fh
db 0Fh,087h,019h,01h,00h,00h ; ja 0x49b595
db 0Fh,0B6h,08Bh ; movzx ecx, byte ptr [ebx + 0x49b5c8]
dd offset loc_49b5c8
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x49b5a4]
dd offset loc_49b5a4
loc_49b48a:
mov al, byte ptr [edi]
test al, al
jle near ptr loc_49b595
movsx edx, al
push edx
push 0
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetWheelStatusEij
jmp near ptr loc_49b595
loc_49b4aa:
mov al, byte ptr [edi]
test al, al
jle near ptr loc_49b595
movsx eax, al
push eax
push 1
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetWheelStatusEij
jmp near ptr loc_49b595
loc_49b4ca:
mov al, byte ptr [edi]
test al, al
jle near ptr loc_49b595
movsx ecx, al
push ecx
push 2
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetWheelStatusEij
jmp near ptr loc_49b595
loc_49b4ea:
mov al, byte ptr [edi]
test al, al
jle near ptr loc_49b595
movsx edx, al
push edx
push 3
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetWheelStatusEij
jmp near ptr loc_49b595
loc_49b50a:
mov al, byte ptr [edi]
test al, al
jle near ptr loc_49b595
movsx eax, al
push eax
push 5
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetPanelStatusEij
push 1
push 5
mov ecx, esi
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
jmp short loc_49b595
loc_49b532:
mov al, byte ptr [edi]
test al, al
jle short loc_49b595
movsx ecx, al
push ecx
push 6
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager14SetPanelStatusEij
push 1
push 6
mov ecx, esi
call near ptr _ZN11CAutomobile14SetPanelDamageE7ePanelsb
jmp short loc_49b595
loc_49b556:
mov al, byte ptr [edi]
test al, al
jle short loc_49b595
movsx edx, al
push edx
push 0
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 0
jmp short loc_49b58e
loc_49b573:
mov al, byte ptr [edi]
test al, al
jle short loc_49b595
movsx eax, al
push eax
push 1
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 1
push 1
loc_49b58e:
mov ecx, esi
call near ptr _ZN11CAutomobile13SetDoorDamageE6eDoorsb
loc_49b595:
inc ebx
inc edi
dec ebp
db 0Fh,085h,0D5h,0FEh,0FFh,0FFh ; jne 0x49b473
pop ebp
loc_49b59f:
pop edi
pop esi
pop ebx
ret
nop
loc_49b5a4:
dd offset loc_49b4ca
dd offset loc_49b4ea
dd offset loc_49b48a
dd offset loc_49b4aa
dd offset loc_49b50a
dd offset loc_49b532
dd offset loc_49b556
dd offset loc_49b573
dd offset loc_49b595
loc_49b5c8:
db 00h,08h,01h,02h,08h,03h,08h,08h,08h,08h,04h,05h,08h,08h,06h,07h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
