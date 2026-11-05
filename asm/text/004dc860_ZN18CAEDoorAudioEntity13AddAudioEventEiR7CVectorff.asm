.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh:near
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff
public loc_4dc88b
public loc_4dc8d2
public loc_4dc8dc
public loc_4dc92b
public loc_4dc966
public loc_4dc96b
public loc_4dc986
public loc_4dc9c8
public loc_4dc9d2
public loc_4dc9d6
public loc_4dc9e0
.text segment byte public use32 'CODE'
_ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff:
push ecx
push ebx
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea eax, [edi - 09Fh]
cmp eax, 3
mov esi, ecx
mov dword ptr [esp + 0Ch], ebx
db 0Fh,087h,053h,01h,00h,00h ; ja 0x4dc9d6
push ebp
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4dc9e0]
dd offset loc_4dc9e0
loc_4dc88b:
push esi
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr loc_4dc9d2
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
mov eax, dword ptr [esi + 07Ch]
mov ebp, dword ptr [esp + 01Ch]
add eax, 012Ch
cmp ebx, eax
mov ebx, dword ptr [esp + 020h]
jbe short loc_4dc8d2
push 03F4A3D71h
push ebx
push ebp
push edi
push 2
mov ecx, esi
call near ptr _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
loc_4dc8d2:
mov ecx, dword ptr [esp + 024h]
push ecx
jmp near ptr loc_4dc96b
loc_4dc8dc:
push esi
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr loc_4dc9d2
push esi
push 09Fh
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
je near ptr loc_4dc9d2
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 01Ch]
push 03F800000h
push edx
push eax
jmp near ptr loc_4dc9c8
loc_4dc92b:
push esi
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne near ptr loc_4dc9d2
mov ecx, dword ptr [esi + 07Ch]
mov ebp, dword ptr [esp + 01Ch]
add ecx, 012Ch
cmp ebx, ecx
mov ebx, dword ptr [esp + 020h]
jbe short loc_4dc966
push 03F800000h
push ebx
push ebp
push edi
push 2
mov ecx, esi
call near ptr _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
loc_4dc966:
mov edx, dword ptr [esp + 024h]
push edx
loc_4dc96b:
push ebx
push ebp
push edi
push 0
mov ecx, esi
call near ptr _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
mov ebx, dword ptr [esp + 010h]
pop ebp
pop edi
mov dword ptr [esi + 07Ch], ebx
pop esi
pop ebx
pop ecx
ret 010h
loc_4dc986:
push esi
push edi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_4dc9d2
push esi
push 0A1h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
je short loc_4dc9d2
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
push 03F4A3D71h
push eax
push ecx
loc_4dc9c8:
push edi
mov ecx, esi
push 2
call near ptr _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
loc_4dc9d2:
mov dword ptr [esi + 07Ch], ebx
pop ebp
loc_4dc9d6:
pop edi
pop esi
pop ebx
pop ecx
ret 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4dc9e0:
dd offset loc_4dc88b
dd offset loc_4dc8dc
dd offset loc_4dc92b
dd offset loc_4dc986
.text ends
end
