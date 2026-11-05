.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV15CAEAudioChannel:byte
extern g_numSoundChannelsUsed:byte
public _ZN15CAEAudioChannelD2Ev
public loc_4d7926
public loc_4d7933
public loc_4d7947
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannelD2Ev:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esi], offset _ZTV15CAEAudioChannel
je short loc_4d7926
dec dword ptr ds:[g_numSoundChannelsUsed]
loc_4d7926:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4d7933
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d7933:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr [esi + 8], 0
je short loc_4d7947
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4d7947:
mov dword ptr [esi + 0Ch], 0
pop esi
ret
.text ends
end
