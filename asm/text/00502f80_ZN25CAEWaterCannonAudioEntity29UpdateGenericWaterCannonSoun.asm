.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager15RequestNewSoundEP8CAESound:near
extern _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs:near
extern _ZN8CAESound11SetPositionE7CVector:near
extern _ZN8CAESound9StopSoundEv:near
public _ZN25CAEWaterCannonAudioEntity29UpdateGenericWaterCannonSoundEhsssff7CVectorf
public loc_503017
public loc_503049
public loc_503059
.text segment byte public use32 'CODE'
_ZN25CAEWaterCannonAudioEntity29UpdateGenericWaterCannonSoundEhsssff7CVectorf:
mov al, byte ptr [esp + 4]
push ebx
push esi
test al, al
movsx eax, word ptr [esp + 010h]
push edi
mov esi, ecx
je near ptr loc_503049
mov ecx, dword ptr [esp + 024h]
lea edi, [esi + eax*4 + 090h]
mov eax, dword ptr [edi]
test eax, eax
jne short loc_503017
push eax
push eax
push eax
push eax
mov eax, dword ptr [esp + 038h]
push 03F800000h
push 03F800000h
push 03F800000h
push ecx
mov ecx, dword ptr [esp + 04Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 048h]
push esi
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 048h]
push ecx
lea ebx, [esi + 8]
push edx
mov ecx, ebx
call near ptr _ZN8CAESound10InitialiseEssP14CAEAudioEntity7CVectorffffhtfs
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 01Ch], ecx
push ebx
mov ecx, offset AESoundManager
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], edx
mov word ptr [esi + 05Eh], 4
call near ptr _ZN15CAESoundManager15RequestNewSoundEP8CAESound
mov dword ptr [edi], eax
pop edi
pop esi
pop ebx
ret 028h
loc_503017:
mov dword ptr [eax + 014h], ecx
mov edx, dword ptr [edi]
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx + 01Ch], eax
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [edi]
call near ptr _ZN8CAESound11SetPositionE7CVector
pop edi
pop esi
pop ebx
ret 028h
loc_503049:
mov ecx, dword ptr [esi + eax*4 + 090h]
test ecx, ecx
je short loc_503059
call near ptr _ZN8CAESound9StopSoundEv
loc_503059:
pop edi
pop esi
pop ebx
ret 028h
db 090h
.text ends
end
