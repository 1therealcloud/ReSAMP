.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern TheCamera:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN10CCollision25SortOutCollisionAfterLoadEv:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN12CAudioEngine11RetuneRadioEa:near
extern _ZN12CAudioEngine20SetMusicMasterVolumeEa:near
extern _ZN12CAudioEngine22SetEffectsMasterVolumeEa:near
extern _ZN21CAEVehicleAudioEntity21TurnOnRadioForVehicleEv:near
extern _ZN5CGame9currLevelE:byte
extern _ZN7CCamera11ProcessFadeEv:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera4FadeEfs:near
extern _ZN7CReplay19MarkEverythingAsNewEv:near
extern _ZN7CReplay19RestoreStuffFromMemEv:near
extern _ZN7CReplay20bPlayingBackFromFileE:byte
extern _ZN7CReplay4InitEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN9CTheZones20GetLevelFromPositionEPK7CVector:near
extern gFireManager:byte
extern sub_539d50:near
extern unk_97fabc:byte
extern unk_97fac0:byte
extern unk_97fac4:byte
extern unk_97fac8:byte
extern unk_97facc:byte
extern unk_ba6797:byte
extern unk_ba6798:byte
public _ZN7CReplay14FinishPlaybackEv
public loc_45f0b3
public loc_45f0cd
public loc_45f171
.text segment byte public use32 'CODE'
_ZN7CReplay14FinishPlaybackEv:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
sub esp, 0Ch
cmp al, 1
jne near ptr loc_45f171
call near ptr _ZN7CReplay19RestoreStuffFromMemEv
mov al, byte ptr ds:[unk_97facc]
test al, al
mov byte ptr ds:[_ZN7CReplay4ModeE], 0
je short loc_45f0b3
mov eax, dword ptr ds:[unk_97fac8]
mov ecx, dword ptr ds:[unk_97fac4]
mov edx, dword ptr ds:[unk_97fac0]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 0Ch], edx
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
mov dword ptr ds:[_ZN5CGame9currLevelE], eax
call near ptr _ZN10CCollision25SortOutCollisionAfterLoadEv
lea ecx, [esp + 4]
push ecx
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
add esp, 8
loc_45f0b3:
mov al, byte ptr ds:[_ZN7CReplay20bPlayingBackFromFileE]
test al, al
mov byte ptr ds:[unk_97facc], 0
je short loc_45f0cd
call near ptr _ZN7CReplay4InitEv
call near ptr _ZN7CReplay19MarkEverythingAsNewEv
loc_45f0cd:
push 0
push 0
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push 0
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
mov ecx, offset TheCamera
call near ptr _ZN7CCamera11ProcessFadeEv
push 1
push 03F800000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
mov ecx, offset gFireManager
call near ptr sub_539d50
xor edx, edx
mov dl, byte ptr ds:[unk_ba6797]
mov ecx, offset AudioEngine
push edx
call near ptr _ZN12CAudioEngine22SetEffectsMasterVolumeEa
xor eax, eax
mov al, byte ptr ds:[unk_ba6798]
mov ecx, offset AudioEngine
push eax
call near ptr _ZN12CAudioEngine20SetMusicMasterVolumeEa
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_45f171
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, eax
add esp, 8
add ecx, 0138h
call near ptr _ZN21CAEVehicleAudioEntity21TurnOnRadioForVehicleEv
xor ecx, ecx
mov cl, byte ptr ds:[unk_97fabc]
push ecx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine11RetuneRadioEa
loc_45f171:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
