.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity27ProcessDummyStateTransitionEsfR14cVehicleParams:near
extern fOne:byte
extern fZero:byte
extern unk_8cbbf0:byte
extern unk_8cbbf4:byte
extern unk_b6b9a0:byte
public _ZN21CAEVehicleAudioEntity25ProcessDummyVehicleEngineER14cVehicleParams
public loc_5014b0
public loc_501505
public loc_501529
public loc_501570
public loc_501578
public loc_50158c
public loc_5015aa
public loc_5015c5
public loc_5015cb
public loc_5015d5
public loc_5015f3
public loc_50160a
public loc_501616
public loc_50161e
public loc_50162e
public loc_501634
public loc_501640
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity25ProcessDummyVehicleEngineER14cVehicleParams:
push esi
mov esi, ecx
cmp word ptr [esi + 0E0h], -1
jne short loc_5014b0
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
db 0Fh,084h,07Eh,01h,00h,00h ; je 0x50162e
loc_5014b0:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_501529
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_501505
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_501505
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
db 0Fh,085h,029h,01h,00h,00h ; jne 0x50162e
loc_501505:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
mov byte ptr [esi + 0A9h], 0
pop esi
ret 4
loc_501529:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 010h]
test byte ptr [eax + 0428h], 010h
db 0Fh,084h,0D9h,00h,00h,00h ; je 0x501616
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_501570
fld dword ptr [ecx + 01Ch]
fdiv dword ptr [eax + 058h]
fabs
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
db 07Bh,04Fh ; jnp 0x5015aa
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
db 075h,03Ch ; jne 0x5015aa
fstp st(0)
loc_501570:
mov dword ptr [esp + 8], 0
loc_501578:
mov edx, dword ptr [esi + 4]
mov al, byte ptr [edx + 036h]
and al, 0F8h
cmp al, 020h
jne short loc_50158c
mov dword ptr [esp + 8], 0
loc_50158c:
movsx eax, byte ptr [esi + 0A9h]
cmp eax, 0Ah
db 0Fh,087h,082h,00h,00h,00h ; ja 0x50161e
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x501640]
dd offset loc_501640
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x501634]
dd offset loc_501634
loc_5015aa:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5015c5
fstp st(0)
mov dword ptr [esp + 8], 03F800000h
db 0EBh,0B3h ; jmp 0x501578
loc_5015c5:
fstp dword ptr [esp + 8]
db 0EBh,0ADh ; jmp 0x501578
loc_5015cb:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_8cbbf0]
loc_5015d5:
fnstsw ax
test ah, 5
jp short loc_5015f3
push ecx
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov eax, 1
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity27ProcessDummyStateTransitionEsfR14cVehicleParams
pop esi
ret 4
loc_5015f3:
push ecx
mov ecx, dword ptr [esp + 0Ch]
push ecx
mov eax, 2
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity27ProcessDummyStateTransitionEsfR14cVehicleParams
pop esi
ret 4
loc_50160a:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_8cbbf4]
jmp short loc_5015d5
loc_501616:
mov dword ptr [esp + 8], 0
loc_50161e:
push ecx
mov ecx, dword ptr [esp + 0Ch]
push ecx
xor eax, eax
push eax
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity27ProcessDummyStateTransitionEsfR14cVehicleParams
loc_50162e:
pop esi
ret 4
mov edi, edi
loc_501634:
dd offset loc_5015cb
dd offset loc_50160a
dd offset loc_50161e
loc_501640:
db 00h,00h,01h,02h,02h,02h,02h,02h,02h,02h,00h,090h,090h,090h,090h,090h
.text ends
end
