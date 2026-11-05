.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern _ZN8CWeather14UnderWaternessE:byte
extern fOne:byte
extern fZero:byte
extern sub_4f9e90:near
extern unk_858b38:byte
extern unk_858b3c:byte
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_858cc8:byte
extern unk_862d50:byte
extern unk_8cbed4:byte
extern unk_b6b9a0:byte
extern unk_b6ba74:byte
public _ZN21CAEVehicleAudioEntity17ProcessBoatEngineER14cVehicleParams
public loc_5003d3
public loc_500428
public loc_500448
public loc_500487
public loc_5004b7
public loc_5004c1
public loc_5004f9
public loc_500510
public loc_500521
public loc_500527
public loc_50056e
public loc_500587
public loc_5005b7
public loc_5005d0
public loc_5005d2
public loc_500604
public loc_500621
public loc_500668
public loc_500691
public loc_5006bb
public loc_5006e0
public loc_500703
public loc_500705
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity17ProcessBoatEngineER14cVehicleParams:
sub esp, 8
push esi
mov esi, ecx
cmp word ptr [esi + 0E0h], -1
jne short loc_5003d3
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_500705
loc_5003d3:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_500448
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_500428
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_500428
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_500705
loc_500428:
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push edx
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
mov word ptr [esi + 0E0h], ax
pop esi
add esp, 8
ret 4
loc_500448:
push ebx
push edi
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [edi + 010h]
test byte ptr [ebx + 0428h], 010h
je near ptr loc_5006bb
mov al, byte ptr [esi + 0A8h]
test al, al
jne near ptr loc_5006bb
mov eax, dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE]
test eax, eax
je short loc_500487
mov al, byte ptr [esi + 0A5h]
test al, al
je short loc_500487
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity16GetAccelAndBrakeER14cVehicleParams
loc_500487:
mov eax, dword ptr [edi + 010h]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 024h]
add eax, 020h
fadd dword ptr [eax]
fmul dword ptr ds:[fZero]
fadd dword ptr [eax + 8]
fsubr dword ptr ds:[fOne]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_5004b7
fstp dword ptr [esp + 018h]
jmp short loc_5004c1
loc_5004b7:
fstp st(0)
mov dword ptr [esp + 018h], 03F800000h
loc_5004c1:
fld dword ptr [ebx + 05A4h]
fmul dword ptr ds:[unk_858b3c]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_5004f9
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_5004f9
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_500510
loc_5004f9:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_500510
fstp st(0)
fld dword ptr ds:[fOne]
loc_500510:
test byte ptr [ebx + 05ACh], 2
je short loc_500521
fld dword ptr ds:[unk_862d50]
jmp short loc_500527
loc_500521:
fld dword ptr ds:[unk_b6ba74]
loc_500527:
fmul st(0), st(1)
fadd dword ptr ds:[unk_858cc8]
fld dword ptr ds:[unk_8cbed4]
fmul dword ptr [esp + 018h]
fadd st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
fmul dword ptr ds:[unk_858b3c]
fsub dword ptr ds:[unk_858b3c]
fst dword ptr [esp + 0Ch]
fld dword ptr [esi + 0234h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50056e
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 0234h], ecx
loc_50056e:
fld dword ptr [esi + 0230h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_500587
fst dword ptr [esi + 0230h]
loc_500587:
fld dword ptr [esp + 018h]
fcomp dword ptr [esi + 0234h]
fld dword ptr [esi + 0234h]
fnstsw ax
test ah, 041h
jne short loc_5005b7
fadd dword ptr ds:[unk_858b38]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_5005d0
fstp dword ptr [esp + 018h]
jmp short loc_5005d2
loc_5005b7:
fsub dword ptr ds:[unk_858b38]
fld dword ptr [esp + 018h]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_5005d0
fstp dword ptr [esp + 018h]
jmp short loc_5005d2
loc_5005d0:
fstp st(0)
loc_5005d2:
fcom dword ptr [esi + 0230h]
fld dword ptr [esi + 0230h]
fnstsw ax
test ah, 041h
jne short loc_500604
fadd dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 010h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_500621
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], edx
jmp short loc_500621
loc_500604:
fsub dword ptr ds:[unk_858b3c]
fstp dword ptr [esp + 010h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_500621
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], eax
loc_500621:
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne short loc_500668
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
push 0C2C80000h
push 03F800000h
push 0
push ecx
push 2
mov ecx, esi
call near ptr sub_4f9e90
fld dword ptr [esp + 0Ch]
fadd dword ptr ds:[unk_858b44]
mov edx, dword ptr [esp + 018h]
push ecx
fstp dword ptr [esp]
push edx
jmp short loc_500691
loc_500668:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 018h]
xor edx, edx
mov dx, word ptr [esi + 0E0h]
push eax
push ecx
push 0
mov ecx, esi
push edx
push 2
call near ptr sub_4f9e90
push 0C2C80000h
push 03F800000h
loc_500691:
push 01Ch
push 013h
mov ecx, esi
push 3
call near ptr sub_4f9e90
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 018h]
pop edi
pop ebx
mov dword ptr [esi + 0230h], eax
mov dword ptr [esi + 0234h], ecx
pop esi
add esp, 8
ret 4
loc_5006bb:
mov ecx, dword ptr [esi + 0F8h]
xor edi, edi
cmp ecx, edi
je short loc_5006e0
push edi
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F8h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F8h], edi
loc_5006e0:
mov ecx, dword ptr [esi + 0100h]
cmp ecx, edi
je short loc_500703
push edi
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0100h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0100h], edi
loc_500703:
pop edi
pop ebx
loc_500705:
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h
.text ends
end
