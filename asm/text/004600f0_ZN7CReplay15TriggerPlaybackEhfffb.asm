.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern AudioEngine:byte
extern CFireManager__DestroyAllFxSystems:near
extern TheCamera:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN10CCollision25SortOutCollisionAfterLoadEv:near
extern _ZN10CExplosion18ClearAllExplosionsEv:near
extern _ZN10CSkidmarks5ClearEv:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh:near
extern _ZN13CPlaneBanners4InitEv:near
extern _ZN14CWeaponEffects15ClearCrossHairsEv:near
extern _ZN20CAERadioTrackManager24GetCurrentRadioStationIDEv:near
extern _ZN5CDraw6SetFOVEf:near
extern _ZN5CGame8currAreaE:byte
extern _ZN5CGame9currLevelE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera11ProcessFadeEv:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera4FadeEfs:near
extern _ZN7CCamera7RestoreEv:near
extern _ZN7CObject26DeleteAllTempObjectsInAreaE7CVectorf:near
extern _ZN7CReplay15CreatePlayerPedEv:near
extern _ZN7CReplay15StoreStuffInMemEv:near
extern _ZN7CReplay19bAllowLookAroundCamE:byte
extern _ZN7CReplay20bPlayingBackFromFileE:byte
extern _ZN7CReplay24FindFirstFocusCoordinateEP7CVector:near
extern _ZN7CReplay29StreamAllNecessaryCarsAndPedsEv:near
extern _ZN7CReplay32InitialisePedPoolConversionTableEv:near
extern _ZN7CReplay36InitialiseVehiclePoolConversionTableEv:near
extern _ZN7CReplay38EmptyPedsAndVehiclePools_NoDestructorsEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay7BuffersE:byte
extern _ZN9CTheZones20GetLevelFromPositionEPK7CVector:near
extern gFireManager:byte
extern sub_721d30:near
extern unk_97fab8:byte
extern unk_97fabc:byte
extern unk_97fac0:byte
extern unk_97fac4:byte
extern unk_97fac8:byte
extern unk_97facc:byte
extern unk_97fad0:byte
extern unk_97fb24:byte
extern unk_97fb28:byte
extern unk_97fb2c:byte
extern unk_97fb30:byte
extern unk_97fb64:byte
extern unk_97fb68:byte
extern unk_97fb6c:byte
extern unk_97fb7c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN7CReplay15TriggerPlaybackEhfffb
public loc_460178
public loc_46017e
public loc_460190
public loc_46019e
public loc_4601ab
public loc_4601b5
public loc_4601c7
public loc_4601d1
public loc_460277
public loc_46028b
public loc_46029d
public loc_4602a2
public loc_4602d7
public loc_4602dd
public loc_460341
.text segment byte public use32 'CODE'
_ZN7CReplay15TriggerPlaybackEhfffb:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
sub esp, 0Ch
push ebx
xor ebx, ebx
cmp al, bl
jne near ptr loc_460341
call near ptr sub_721d30
mov al, byte ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
mov byte ptr ds:[unk_97fb30], al
mov eax, dword ptr [esp + 020h]
push ebx
push -1
mov byte ptr ds:[_ZN7CReplay4ModeE], 1
mov dword ptr ds:[unk_97fb2c], ecx
mov dword ptr ds:[unk_97fb28], edx
mov dword ptr ds:[unk_97fb24], eax
mov byte ptr ds:[_ZN7CReplay20bPlayingBackFromFileE], bl
mov byte ptr ds:[_ZN7CReplay19bAllowLookAroundCamE], 1
mov dword ptr ds:[unk_97fad0], ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_460178
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager24GetCurrentRadioStationIDEv
movsx ecx, al
push ebx
mov dword ptr ds:[unk_97fabc], ecx
push ebx
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine9StopRadioEP21tVehicleAudioSettingsh
jmp short loc_46017e
loc_460178:
mov dword ptr ds:[unk_97fabc], ebx
loc_46017e:
mov dl, byte ptr ds:[_ZN5CGame8currAreaE]
mov byte ptr ds:[unk_97fab8], dl
xor eax, eax
mov dl, 2
mov edi, edi
loc_460190:
cmp byte ptr [eax + unk_97fb7c], dl
je short loc_46019e
inc eax
cmp eax, 8
jl short loc_460190
loc_46019e:
inc eax
and eax, 080000007h
jns short loc_4601ab
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_4601ab:
mov cl, byte ptr [eax + unk_97fb7c]
cmp cl, dl
je short loc_4601d1
loc_4601b5:
cmp cl, 1
je short loc_4601d1
inc eax
and eax, 080000007h
jns short loc_4601c7
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_4601c7:
mov cl, byte ptr [eax + unk_97fb7c]
cmp cl, dl
jne short loc_4601b5
loc_4601d1:
mov byte ptr ds:[unk_97fb6c], al
movzx eax, al
imul eax, eax, 0186A0h
push 0497423FEh
add eax, offset _ZN7CReplay7BuffersE
sub esp, 0Ch
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr ds:[unk_97fb68], eax
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr ds:[unk_97fb64], ebx
mov dword ptr [ecx + 8], edx
call near ptr _ZN7CObject26DeleteAllTempObjectsInAreaE7CVectorf
add esp, 010h
call near ptr _ZN7CReplay15StoreStuffInMemEv
call near ptr _ZN7CReplay32InitialisePedPoolConversionTableEv
call near ptr _ZN7CReplay36InitialiseVehiclePoolConversionTableEv
call near ptr _ZN7CReplay38EmptyPedsAndVehiclePools_NoDestructorsEv
call near ptr _ZN10CSkidmarks5ClearEv
call near ptr _ZN7CReplay29StreamAllNecessaryCarsAndPedsEv
call near ptr _ZN7CReplay15CreatePlayerPedEv
mov dword ptr ds:[_ZN6CWorld7PlayersE], eax
cmp byte ptr [esp + 024h], bl
jne near ptr loc_4602d7
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebx
mov byte ptr ds:[unk_97facc], 1
lea ecx, [eax + 030h]
jne short loc_460277
mov ecx, offset unk_b6f02c
loc_460277:
cmp eax, ebx
mov ecx, dword ptr [ecx]
mov dword ptr ds:[unk_97fac8], ecx
lea ecx, [eax + 030h]
jne short loc_46028b
mov ecx, offset unk_b6f02c
loc_46028b:
cmp eax, ebx
mov edx, dword ptr [ecx + 4]
mov dword ptr ds:[unk_97fac4], edx
je short loc_46029d
add eax, 030h
jmp short loc_4602a2
loc_46029d:
mov eax, offset unk_b6f02c
loc_4602a2:
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 4]
push ecx
mov dword ptr ds:[unk_97fac0], eax
call near ptr _ZN7CReplay24FindFirstFocusCoordinateEP7CVector
lea edx, [esp + 8]
push edx
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
mov dword ptr ds:[_ZN5CGame9currLevelE], eax
call near ptr _ZN10CCollision25SortOutCollisionAfterLoadEv
lea eax, [esp + 0Ch]
push eax
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
add esp, 0Ch
jmp short loc_4602dd
loc_4602d7:
mov byte ptr ds:[unk_97facc], bl
loc_4602dd:
call near ptr _ZN14CWeaponEffects15ClearCrossHairsEv
call near ptr _ZN10CExplosion18ClearAllExplosionsEv
call near ptr _ZN13CPlaneBanners4InitEv
mov ecx, offset gFireManager
call near ptr CFireManager__DestroyAllFxSystems
mov ecx, offset TheCamera
call near ptr _ZN7CCamera7RestoreEv
push 0428C0000h
call near ptr _ZN5CDraw6SetFOVEf
add esp, 4
push ebx
push ebx
push ebx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push ebx
push ebx
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
mov ecx, offset TheCamera
call near ptr _ZN7CCamera11ProcessFadeEv
push 1
push 03FC00000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
loc_460341:
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
