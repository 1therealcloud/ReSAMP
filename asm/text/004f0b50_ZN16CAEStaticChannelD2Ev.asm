.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannelD2Ev:near
extern _ZTV16CAEStaticChannel:byte
extern _eh_handler_4f0b50:near
extern g_numSoundChannelsUsed:byte
public _ZN16CAEStaticChannelD2Ev
public loc_4f0b88
public loc_4f0b95
public loc_4f0ba9
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannelD2Ev:
push -1
push offset _eh_handler_4f0b50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV16CAEStaticChannel
mov eax, dword ptr [esi + 8]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4f0b88
dec dword ptr ds:[g_numSoundChannelsUsed]
loc_4f0b88:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4f0b95
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4f0b95:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr [esi + 8], 0
je short loc_4f0ba9
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4f0ba9:
mov ecx, esi
mov dword ptr [esi + 0Ch], 0
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN15CAEAudioChannelD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
