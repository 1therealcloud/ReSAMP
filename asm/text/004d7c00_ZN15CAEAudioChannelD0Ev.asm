.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV15CAEAudioChannel:byte
extern _ZdlPv:near
extern g_numSoundChannelsUsed:byte
public _ZN15CAEAudioChannelD0Ev
public loc_4d7c16
public loc_4d7c23
public loc_4d7c37
public loc_4d7c4e
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannelD0Ev:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esi], offset _ZTV15CAEAudioChannel
je short loc_4d7c16
dec dword ptr ds:[g_numSoundChannelsUsed]
loc_4d7c16:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4d7c23
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d7c23:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr [esi + 8], 0
je short loc_4d7c37
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4d7c37:
test byte ptr [esp + 8], 1
mov dword ptr [esi + 0Ch], 0
je short loc_4d7c4e
push esi
call near ptr _ZdlPv
add esp, 4
loc_4d7c4e:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
