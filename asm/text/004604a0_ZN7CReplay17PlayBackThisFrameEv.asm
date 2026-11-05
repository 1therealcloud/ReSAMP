.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine20SetMusicMasterVolumeEa:near
extern _ZN12CAudioEngine22SetEffectsMasterVolumeEa:near
extern _ZN7CReplay20ProcessLookAroundCamEv:near
extern _ZN7CReplay30PlayBackThisFrameInterpolationEP22CAddressInReplayBufferfPj:near
extern unk_97fb64:byte
extern unk_ba6797:byte
extern unk_ba6798:byte
public _ZN7CReplay17PlayBackThisFrameEv
public loc_4604de
.text segment byte public use32 'CODE'
_ZN7CReplay17PlayBackThisFrameEv:
push 0
push 03F800000h
push offset unk_97fb64
call near ptr _ZN7CReplay30PlayBackThisFrameInterpolationEP22CAddressInReplayBufferfPj
add esp, 0Ch
test al, al
je short loc_4604de
xor eax, eax
mov al, byte ptr ds:[unk_ba6797]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine22SetEffectsMasterVolumeEa
xor ecx, ecx
mov cl, byte ptr ds:[unk_ba6798]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine20SetMusicMasterVolumeEa
ret
loc_4604de:
call near ptr _ZN7CReplay20ProcessLookAroundCamEv
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine22SetEffectsMasterVolumeEa
push 0
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine20SetMusicMasterVolumeEa
ret
db 090h,090h,090h,090h
.text ends
end
