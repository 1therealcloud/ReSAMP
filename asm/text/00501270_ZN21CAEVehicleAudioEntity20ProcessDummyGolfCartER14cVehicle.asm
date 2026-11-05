.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN15CAEAudioUtility10AudioLog10Ef:near
extern _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:near
extern _ZN8CAESound24SetIndividualEnvironmentEtt:near
extern _ZN8CAESound9StopSoundEv:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_859068:byte
extern unk_8cbfcc:byte
extern unk_8cbfd0:byte
extern unk_8cbfd8:byte
extern unk_b6b9a0:byte
extern unk_b6ba9c:byte
public _ZN21CAEVehicleAudioEntity20ProcessDummyGolfCartER14cVehicleParams
public loc_5012a1
public loc_5012f6
public loc_50131b
public loc_501370
public loc_501378
public loc_50138e
public loc_5013d0
public loc_5013eb
public loc_5013f1
public loc_501465
public loc_501468
public loc_501478
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity20ProcessDummyGolfCartER14cVehicleParams:
push ecx
push esi
mov esi, ecx
cmp word ptr [esi + 0E0h], -1
jne short loc_5012a1
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov word ptr [esi + 0E0h], ax
je near ptr loc_501478
loc_5012a1:
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
xor edx, edx
mov dx, word ptr [esi + 0DCh]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_50131b
mov ax, word ptr [esi + 0E0h]
db 066h,02Dh,07h,00h ; sub ax, 7
test ax, ax
jl short loc_5012f6
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_5012f6
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esi + 0DCh]
sete al
test al, al
jne near ptr loc_501478
loc_5012f6:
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
loc_50131b:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx + 010h]
test byte ptr [eax + 0428h], 010h
je near ptr loc_501465
mov al, byte ptr [esi + 0A8h]
test al, al
jne near ptr loc_501465
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_501370
fld dword ptr [ecx + 01Ch]
fdiv dword ptr [eax + 058h]
fabs
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_5013d0
fld st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_5013d0
fstp st(0)
loc_501370:
mov dword ptr [esp + 0Ch], 0
loc_501378:
mov ecx, dword ptr [esi + 4]
mov dl, byte ptr [ecx + 036h]
and dl, 0F8h
cmp dl, 020h
jne short loc_50138e
mov dword ptr [esp + 0Ch], 0
loc_50138e:
fld dword ptr [esp + 0Ch]
fcomp qword ptr ds:[unk_859068]
fnstsw ax
test ah, 5
jp short loc_5013f1
mov ecx, dword ptr [esi + 0F0h]
test ecx, ecx
je near ptr loc_501478
push 0
push 4
call near ptr _ZN8CAESound24SetIndividualEnvironmentEtt
mov ecx, dword ptr [esi + 0F0h]
call near ptr _ZN8CAESound9StopSoundEv
mov dword ptr [esi + 0F0h], 0
pop esi
pop ecx
ret 4
loc_5013d0:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5013eb
fstp st(0)
mov dword ptr [esp + 0Ch], 03F800000h
jmp short loc_501378
loc_5013eb:
fstp dword ptr [esp + 0Ch]
jmp short loc_501378
loc_5013f1:
mov eax, dword ptr [esp + 0Ch]
push offset unk_8cbfd8
push 4
push eax
call near ptr _ZN15CAEAudioUtility18GetPiecewiseLinearEfsPA2_f
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
push ecx
call near ptr _ZN15CAEAudioUtility10AudioLog10Ef
fmul dword ptr ds:[g_blendDist_]
add esp, 010h
push 040000000h
fadd dword ptr ds:[unk_8cbfcc]
xor eax, eax
mov ax, word ptr [esi + 0DCh]
fstp dword ptr [esp + 8]
fld dword ptr ds:[unk_b6ba9c]
mov edx, dword ptr [esp + 8]
fmul dword ptr [esp + 010h]
push edx
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 0E0h]
fadd dword ptr ds:[unk_8cbfd0]
fstp dword ptr [esp]
push 0
push eax
push ecx
push 1
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
pop esi
pop ecx
ret 4
loc_501465:
push edi
xor edi, edi
loc_501468:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_501468
pop edi
loc_501478:
pop esi
pop ecx
ret 4
db 090h,090h,090h
.text ends
end
