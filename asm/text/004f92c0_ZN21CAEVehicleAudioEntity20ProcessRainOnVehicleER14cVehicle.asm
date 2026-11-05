.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern unk_859014:byte
extern unk_8cbd94:byte
extern unk_8cc30c:byte
extern unk_b6b9ec:byte
public _ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams
public loc_4f9340
public loc_4f9343
public loc_4f93a9
public loc_4f93ab
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity20ProcessRainOnVehicleER14cVehicleParams:
push ecx
push ebx
push esi
push edi
push 6
mov esi, ecx
push 069h
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4f93ab
fld dword ptr ds:[unk_8cc30c]
fcom dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jne near ptr loc_4f93a9
fld dword ptr ds:[unk_b6b9ec]
inc word ptr [esi + 0B2h]
mov ax, word ptr [esi + 0B2h]
fadd st(0), st(1)
cmp ax, word ptr ds:[unk_8cbd94]
fstp dword ptr [esp + 0Ch]
fstp st(0)
jl near ptr loc_4f93ab
push 0Fh
push 0Ch
mov word ptr [esi + 0B2h], 0
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [ecx + 014h]
add esp, 8
test edx, edx
je short loc_4f9340
lea ecx, [edx + 030h]
jmp short loc_4f9343
loc_4f9340:
add ecx, 4
loc_4f9343:
mov edx, dword ptr [esp + 0Ch]
mov ebx, dword ptr [ecx]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push esi
mov dword ptr [edx + 4], ebx
push eax
lea edi, [esi + 8]
mov dword ptr [edx + 8], ecx
push 6
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 028h], 03DCCCCCDh
mov dword ptr [esi + 020h], 03F800000h
mov dword ptr [esi + 014h], 08Eh
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
pop edi
pop esi
pop ebx
pop ecx
ret 4
loc_4f93a9:
fstp st(0)
loc_4f93ab:
pop edi
pop esi
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
