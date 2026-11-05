.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
public _ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff
public loc_4fad95
public loc_4fad98
public loc_4fae09
public loc_4fae19
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity25UpdateGenericVehicleSoundEssssfff:
movsx eax, word ptr [esp + 4]
fld dword ptr [esp + 018h]
push ebx
push ebp
push esi
mov esi, ecx
lea ebx, [esi + eax*8 + 0E8h]
mov eax, dword ptr [ebx]
test eax, eax
fadd dword ptr [esi + 0D8h]
push edi
fstp dword ptr [esp + 028h]
jne near ptr loc_4fae09
mov ebp, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
push ebp
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4fae19
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4fad95
lea eax, [ecx + 030h]
jmp short loc_4fad98
loc_4fad95:
add eax, 4
loc_4fad98:
mov edx, dword ptr [esp + 028h]
push 0
push 0
push 0
push 0
push 03F800000h
push 03F800000h
push 03F800000h
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 04Ch]
push esi
push ecx
lea edi, [esi + 8]
push ebp
mov ecx, edi
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
mov dword ptr [esi + 024h], ecx
push edi
mov ecx, offset AESoundManager
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 01Ch], eax
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [ebx], eax
pop edi
pop esi
pop ebp
pop ebx
ret 01Ch
loc_4fae09:
mov edx, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 014h], edx
mov eax, dword ptr [ebx]
mov dword ptr [eax + 01Ch], ecx
loc_4fae19:
pop edi
pop esi
pop ebp
pop ebx
ret 01Ch
.text ends
end
