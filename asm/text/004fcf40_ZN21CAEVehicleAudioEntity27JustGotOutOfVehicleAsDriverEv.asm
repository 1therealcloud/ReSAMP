.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN21CAEVehicleAudioEntity16PlayReverseSoundEsff:near
extern _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff:near
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern unk_8cbd50:byte
public _ZN21CAEVehicleAudioEntity27JustGotOutOfVehicleAsDriverEv
public loc_4fcf98
public loc_4fcfc8
public loc_4fcfd0
public loc_4fcffe
public loc_4fd040
public loc_4fd04e
public loc_4fd060
public loc_4fd07e
public loc_4fd097
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity27JustGotOutOfVehicleAsDriverEv:
push ecx
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 080h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
push edi
mov byte ptr [esi + 0A7h], bl
je near ptr loc_4fcffe
cmp al, 1
je near ptr loc_4fcffe
cmp al, 5
je short loc_4fcfc8
cmp al, 4
je short loc_4fcfc8
cmp al, 6
je short loc_4fcfc8
cmp al, 2
je near ptr loc_4fd097
cmp al, 8
jne short loc_4fcf98
push 0C2C80000h
push 03F800000h
push -1
call near ptr _ZN21CAEVehicleAudioEntity19PlayTrainBrakeSoundEsff
pop edi
pop esi
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE], ebx
pop ebx
pop ecx
ret
loc_4fcf98:
cmp al, 9
jne near ptr loc_4fd097
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 04Dh]
mov dword ptr [esp + 0Ch], ecx
pop edi
fild dword ptr [esp + 8]
fsub dword ptr ds:[unk_8cbd50]
fstp dword ptr [esi + 0D8h]
pop esi
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE], ebx
pop ebx
pop ecx
ret
loc_4fcfc8:
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4fcfd0:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fcfd0
pop edi
mov dword ptr [esi + 022Ch], 0BF800000h
mov dword ptr [esi + 0230h], 0C2C80000h
pop esi
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE], ebx
pop ebx
pop ecx
ret
loc_4fcffe:
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 04Dh]
mov dword ptr [esp + 0Ch], eax
mov al, byte ptr [esi + 0A9h]
xor edi, edi
cmp al, 6
fild dword ptr [esp + 0Ch]
mov dword ptr [esi + 023Ch], 03F800000h
mov dword ptr [esi + 0240h], 03F800000h
fsub dword ptr ds:[unk_8cbd50]
fstp dword ptr [esi + 0D8h]
jne short loc_4fd060
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4fd040:
cmp di, 2
je short loc_4fd04e
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
loc_4fd04e:
inc edi
cmp di, 0Ch
jl short loc_4fd040
mov byte ptr [esi + 0A9h], 1
jmp short loc_4fd07e
mov edi, edi
loc_4fd060:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4fd060
cmp byte ptr [esi + 0A9h], bl
je short loc_4fd07e
mov byte ptr [esi + 0A9h], 0Ah
loc_4fd07e:
push 0C2C80000h
push 03F800000h
push -1
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity16PlayReverseSoundEsff
mov byte ptr [esi + 0AAh], bl
loc_4fd097:
pop edi
pop esi
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE], ebx
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
