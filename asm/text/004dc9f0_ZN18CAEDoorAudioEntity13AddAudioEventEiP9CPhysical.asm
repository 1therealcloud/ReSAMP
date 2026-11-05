.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESoundManager:byte
extern _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:near
extern _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN18CAEDoorAudioEntity13AddAudioEventEiP9CPhysical
public loc_4dca38
public loc_4dca3b
public loc_4dca57
.text segment byte public use32 'CODE'
_ZN18CAEDoorAudioEntity13AddAudioEventEiP9CPhysical:
cmp dword ptr [esp + 4], 0A3h
push esi
push edi
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov esi, ecx
jne short loc_4dca57
push esi
push 0A3h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_4dca57
mov eax, dword ptr [esi + 080h]
add eax, 0FA0h
cmp edi, eax
jbe short loc_4dca57
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4dca38
add eax, 030h
jmp short loc_4dca3b
loc_4dca38:
lea eax, [ecx + 4]
loc_4dca3b:
push 03F800000h
push 0
push eax
push 0A3h
push 1
mov ecx, esi
call near ptr _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
mov dword ptr [esi + 080h], edi
loc_4dca57:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
