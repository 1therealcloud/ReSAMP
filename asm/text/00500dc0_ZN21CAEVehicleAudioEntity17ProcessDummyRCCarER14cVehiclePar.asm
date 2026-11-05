.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:near
extern fOne:byte
extern fZero:byte
extern unk_8cbf8c:byte
extern unk_8cc0a4:byte
extern unk_b6b9a0:byte
public _ZN21CAEVehicleAudioEntity17ProcessDummyRCCarER14cVehicleParams
public loc_500df1
public loc_500e46
public loc_500e6b
public loc_500e78
public loc_500e8d
public loc_500eca
public loc_500ee5
public loc_500ee9
public loc_500f41
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity17ProcessDummyRCCarER14cVehicleParams:
push ecx
push esi
mov esi, ecx
cmp word ptr [esi + 0E0h], -1
jne short loc_500df1
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_500f41
loc_500df1:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_500e6b
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_500e46
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_500e46
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_500f41
loc_500e46:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
mov byte ptr [esi + 0A9h], 0
pop esi
pop ecx
ret 4
loc_500e6b:
mov al, byte ptr [esi + 0A8h]
test al, al
push edi
je short loc_500e8d
xor edi, edi
loc_500e78:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_500e78
pop edi
pop esi
pop ecx
ret 4
loc_500e8d:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 014h]
fld dword ptr [eax + 01Ch]
fdiv dword ptr [ecx + 058h]
fabs
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_500eca
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_500eca
fstp st(0)
mov dword ptr [esp + 010h], 0
jmp short loc_500ee9
loc_500eca:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_500ee5
fstp st(0)
mov dword ptr [esp + 010h], 03F800000h
jmp short loc_500ee9
loc_500ee5:
fstp dword ptr [esp + 010h]
loc_500ee9:
mov edi, dword ptr [esp + 010h]
push offset unk_8cc0a4
push 4
push edi
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
fstp dword ptr [esp + 01Ch]
push offset unk_8cbf8c
push 4
push edi
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 020h]
add esp, 018h
push 03F800000h
push edx
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
xor edx, edx
mov dx, word ptr [esi + 0E0h]
push eax
push 0
push ecx
mov ecx, esi
push edx
push 2
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
pop edi
loc_500f41:
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
