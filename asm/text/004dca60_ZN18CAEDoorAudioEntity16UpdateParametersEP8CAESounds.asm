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
extern _ZN8CAESound18StopSoundAndForgetEv:near
public _ZN18CAEDoorAudioEntity16UpdateParametersEP8CAESounds
public loc_4dcae9
public loc_4dcafa
public loc_4dcb65
public loc_4dcb76
public loc_4dcb87
public loc_4dcb89
.text segment byte public use32 'CODE'
_ZN18CAEDoorAudioEntity16UpdateParametersEP8CAESounds:
cmp word ptr [esp + 8], 0
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebp
push esi
mov esi, ecx
jle near ptr loc_4dcb89
push ebx
push edi
mov edi, dword ptr [esp + 014h]
mov ecx, dword ptr [edi + 0Ch]
cmp ecx, 09Fh
jne short loc_4dcafa
mov ecx, dword ptr [esi + 07Ch]
add ecx, 02710h
push esi
cmp eax, ecx
push 0A0h
mov ecx, offset AESoundManager
jbe near ptr loc_4dcb76
lea ebx, [edi + 024h]
mov ebp, eax
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_4dcae9
push esi
push 09Fh
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
je short loc_4dcae9
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
push 03F800000h
push 0
push ebx
push 0A0h
push 2
mov ecx, esi
call near ptr _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
loc_4dcae9:
mov ecx, edi
mov dword ptr [esi + 07Ch], ebp
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
pop ebx
pop esi
pop ebp
ret 8
loc_4dcafa:
cmp ecx, 0A1h
jne near ptr loc_4dcb87
mov edx, dword ptr [esi + 07Ch]
add edx, 02710h
cmp eax, edx
push esi
mov ecx, offset AESoundManager
push 0A2h
jbe short loc_4dcb76
lea ebx, [edi + 024h]
mov ebp, eax
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
jne short loc_4dcb65
push esi
push 0A1h
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
je short loc_4dcb65
push 1
push esi
mov ecx, offset AESoundManager
call near ptr _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
push 03F4A3D71h
push 0
push ebx
push 0A2h
push 2
mov ecx, esi
call near ptr _ZN18CAEDoorAudioEntity13PlayDoorSoundEsiR7CVectorff
loc_4dcb65:
mov ecx, edi
mov dword ptr [esi + 07Ch], ebp
call near ptr _ZN8CAESound18StopSoundAndForgetEv
pop edi
pop ebx
pop esi
pop ebp
ret 8
loc_4dcb76:
call near ptr _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
test ax, ax
je short loc_4dcb87
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4dcb87:
pop edi
pop ebx
loc_4dcb89:
pop esi
pop ebp
ret 8
db 090h,090h
.text ends
end
