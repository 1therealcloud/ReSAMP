.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound18StopSoundAndForgetEv:near
public _ZN17CAEPedAudioEntity16StopJetPackSoundEv
public loc_4e113c
public loc_4e1155
public loc_4e116e
.text segment byte public use32 'CODE'
_ZN17CAEPedAudioEntity16StopJetPackSoundEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 09Ch]
test ecx, ecx
je short loc_4e113c
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 09Ch], 0
loc_4e113c:
mov ecx, dword ptr [esi + 0A0h]
test ecx, ecx
je short loc_4e1155
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0A0h], 0
loc_4e1155:
mov ecx, dword ptr [esi + 0A4h]
test ecx, ecx
je short loc_4e116e
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0A4h], 0
loc_4e116e:
pop esi
ret
.text ends
end
