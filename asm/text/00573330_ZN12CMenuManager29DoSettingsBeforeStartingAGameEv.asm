.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern TheCamera:byte
extern _ZN12CAudioEngine5ResetEv:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN4CHud11SetZoneNameEPth:near
extern _ZN6CCheat19m_bHasPlayerCheatedE:byte
extern _ZN6CRadar9ClearBlipEi:near
extern _ZN6CStats17UpdateRespectStatEh:near
extern _ZN6CStats24FavoriteRadioStationListE:byte
extern _ZN7CCamera11ProcessFadeEv:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera4FadeEfs:near
public _ZN12CMenuManager29DoSettingsBeforeStartingAGameEv
public loc_573353
public loc_573381
.text segment byte public use32 'CODE'
_ZN12CMenuManager29DoSettingsBeforeStartingAGameEv:
push esi
mov esi, ecx
push edi
xor eax, eax
mov ecx, 0Eh
mov edi, offset _ZN6CStats24FavoriteRadioStationListE
rep stosd
mov al, byte ptr [esi + 05Ch]
test al, al
je short loc_573353
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine5ResetEv
loc_573353:
push 0Dh
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov byte ptr [esi + 052h], al
mov eax, dword ptr [esi + 02Ch]
add esp, 8
test eax, eax
mov byte ptr [esi + 032h], 1
mov byte ptr [esi + 05Dh], 1
je short loc_573381
push eax
call near ptr _ZN6CRadar9ClearBlipEi
add esp, 4
mov dword ptr [esi + 02Ch], 0
loc_573381:
push 1
call near ptr _ZN6CStats17UpdateRespectStatEh
push 1
push 0
mov byte ptr ds:[_ZN6CCheat19m_bHasPlayerCheatedE], 0
call near ptr _ZN4CHud11SetZoneNameEPth
add esp, 0Ch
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
push 040000000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
