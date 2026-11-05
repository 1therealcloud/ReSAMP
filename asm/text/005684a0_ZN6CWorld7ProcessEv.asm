.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN10CPedGroups7ProcessEv:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN11CEventGroup5FlushEb:near
extern _ZN11CPlayerInfo7ProcessEi:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN11CReferences25PruneAllReferencesInWorldEv:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN12CCutsceneMgr19ms_pCutsceneObjectsE:byte
extern _ZN12CCutsceneMgr21ms_cutscenePlayStatusE:byte
extern _ZN12CLoadMonitor10StartTimerE9ELoadType:near
extern _ZN12CLoadMonitor8EndTimerE9ELoadType:near
extern _ZN16CPedIntelligence19ProcessAfterProcColEv:near
extern _ZN17CVehicleRecording30SaveOrRetrieveDataForThisFrameEv:near
extern _ZN22CInformGroupEventQueue7ProcessEv:near
extern _ZN22CPedScriptedTaskRecord7ProcessEv:near
extern _ZN24CInformFriendsEventQueue7ProcessEv:near
extern _ZN4CPed19PositionAttachedPedEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld12bSecondShiftE:byte
extern _ZN6CWorld16RemoveFallenCarsEv:near
extern _ZN6CWorld16RemoveFallenPedsEv:near
extern _ZN6CWorld20bForceProcessControlE:byte
extern _ZN6CWorld20bProcessCutsceneOnlyE:byte
extern _ZN6CWorld22bNoMoreCollisionTorqueE:byte
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
extern _ZN6CWorld29ms_listObjectsWithControlCodeE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CObject19ProcessControlLogicEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN9CMessages7ProcessEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern __CIpow:near
extern g_LoadMonitor:byte
extern g_ikChainMan:byte
extern sub_4ab8a0:near
extern sub_4ab9c0:near
extern sub_535f00:near
extern sub_542dd0:near
extern sub_542e20:near
extern sub_5647f0:near
extern sub_6186d0:near
extern unk_858b38:byte
extern unk_8cdeec:byte
extern unk_c098e0:byte
extern unk_c0afc0:byte
public _ZN6CWorld7ProcessEv
public loc_5684b0
public loc_5684cd
public loc_5684d1
public loc_5684e0
public loc_5684f7
public loc_56852c
public loc_568543
public loc_568584
public loc_56858c
public loc_568593
public loc_56859e
public loc_5685a1
public loc_5685b1
public loc_5685c0
public loc_5685c4
public loc_5685d2
public loc_568602
public loc_56860c
public loc_568630
public loc_56863b
public loc_568650
public loc_568657
public loc_56865f
public loc_568674
public loc_5686b4
public loc_5686be
public loc_5686e2
public loc_5686ed
public loc_568702
public loc_568709
public loc_568711
public loc_568722
public loc_568730
public loc_568760
public loc_568792
public loc_56879a
public loc_5687a1
public loc_5687a5
public loc_5687b1
public loc_5687c0
public loc_5687f2
public loc_5687fa
public loc_568801
public loc_568805
public loc_568812
public loc_56884d
public loc_568855
public loc_56886f
public loc_568873
public loc_568884
public loc_5688b7
public loc_5688bf
public loc_5688d9
public loc_5688dd
public loc_5688f4
public loc_56892b
public loc_568933
public loc_568987
public loc_568991
public loc_568995
public loc_5689bf
public loc_5689c7
public loc_5689d2
public loc_568a10
public loc_568a5e
public loc_568a66
public loc_568a6d
public loc_568a71
public loc_568a80
public loc_568a8d
public loc_568aba
.text segment byte public use32 'CODE'
_ZN6CWorld7ProcessEv:
push esi
mov esi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test esi, esi
push edi
je short loc_5684d1
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5684b0:
mov eax, dword ptr [esi]
mov cl, byte ptr [eax + 036h]
mov esi, dword ptr [esi + 4]
and cl, 7
cmp cl, 3
jne short loc_5684cd
push eax
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr sub_4ab9c0
loc_5684cd:
test esi, esi
jne short loc_5684b0
loc_5684d1:
xor edi, edi
mov esi, offset _ZN10CPedGroups9ms_groupsE
jmp short loc_5684e0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5684e0:
mov al, byte ptr [edi + unk_c098e0]
test al, al
je short loc_5684f7
push esi
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr sub_4ab8a0
loc_5684f7:
add esi, 02D4h
inc edi
cmp esi, offset unk_c0afc0
jl short loc_5684e0
call near ptr _ZN24CInformFriendsEventQueue7ProcessEv
call near ptr _ZN22CInformGroupEventQueue7ProcessEv
push 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup5FlushEb
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 03Fh
jne short loc_56852c
call near ptr _ZN11CReferences25PruneAllReferencesInWorldEv
loc_56852c:
mov al, byte ptr ds:[_ZN6CWorld20bProcessCutsceneOnlyE]
test al, al
je short loc_5685a1
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
je short loc_5685a1
mov edi, offset _ZN12CCutsceneMgr19ms_pCutsceneObjectsE
loc_568543:
mov esi, dword ptr [edi]
test esi, esi
je short loc_568593
mov eax, dword ptr [esi + 0B0h]
test eax, eax
je short loc_568593
mov ecx, esi
call near ptr sub_535f00
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 02Ch]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_56858c
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_568584
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_56858c
loc_568584:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_56858c:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_568593:
add edi, 4
cmp edi, offset _ZN12CCutsceneMgr21ms_cutscenePlayStatusE
jl short loc_568543
loc_56859e:
pop edi
pop esi
ret
loc_5685a1:
mov esi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test esi, esi
push ebx
mov ebx, 0800h
je short loc_5685c4
loc_5685b1:
mov ecx, dword ptr [esi]
test dword ptr [ecx + 01Ch], ebx
mov esi, dword ptr [esi + 4]
jne short loc_5685c0
call near ptr sub_535f00
loc_5685c0:
test esi, esi
jne short loc_5685b1
loc_5685c4:
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
je near ptr loc_56865f
loc_5685d2:
mov esi, dword ptr [edi]
test dword ptr [esi + 01Ch], ebx
mov edi, dword ptr [edi + 4]
je short loc_56863b
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
je short loc_56860c
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_568602
cmp al, 5
jae short loc_568602
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_568602:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
jmp short loc_568657
loc_56860c:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp eax, esi
jne short loc_568630
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_568657
cmp al, 5
jae short loc_568657
jmp short loc_568650
loc_568630:
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp short loc_568657
loc_56863b:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_568650
test eax, 040000h
je short loc_568657
loc_568650:
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_568657:
test edi, edi
jne near ptr loc_5685d2
loc_56865f:
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
mov byte ptr ds:[_ZN6CWorld20bForceProcessControlE], 1
je near ptr loc_568711
loc_568674:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi + 01Ch]
mov edi, dword ptr [edi + 4]
mov ecx, eax
shr ecx, 6
test cl, 1
je near ptr loc_568709
db 085h,0C3h ; test ebx, eax
je short loc_5686ed
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
je short loc_5686be
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5686b4
cmp al, 5
jae short loc_5686b4
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5686b4:
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
jmp short loc_568709
loc_5686be:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp eax, esi
jne short loc_5686e2
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_568709
cmp al, 5
jae short loc_568709
jmp short loc_568702
loc_5686e2:
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp short loc_568709
loc_5686ed:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_568702
test eax, 040000h
je short loc_568709
loc_568702:
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_568709:
test edi, edi
jne near ptr loc_568674
loc_568711:
mov esi, dword ptr ds:[_ZN6CWorld29ms_listObjectsWithControlCodeE]
test esi, esi
mov byte ptr ds:[_ZN6CWorld20bForceProcessControlE], 0
je short loc_568730
loc_568722:
mov ecx, dword ptr [esi]
mov esi, dword ptr [esi + 4]
call near ptr _ZN7CObject19ProcessControlLogicEv
test esi, esi
jne short loc_568722
loc_568730:
push 1
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor10StartTimerE9ELoadType
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
je near ptr loc_568991
test edi, edi
mov byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE], 0
je short loc_5687a5
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_568760:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi + 01Ch]
mov edi, dword ptr [edi + 4]
shr eax, 5
test al, 1
jne short loc_5687a1
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 02Ch]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_56879a
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_568792
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_56879a
loc_568792:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_56879a:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_5687a1:
test edi, edi
jne short loc_568760
loc_5687a5:
mov byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE], 1
mov ebx, 4
loc_5687b1:
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
je short loc_568805
jmp short loc_5687c0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5687c0:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi + 01Ch]
mov edi, dword ptr [edi + 4]
shr eax, 5
test al, 1
jne short loc_568801
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 02Ch]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_5687fa
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_5687f2
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_5687fa
loc_5687f2:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_5687fa:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_568801:
test edi, edi
jne short loc_5687c0
loc_568805:
dec ebx
jne short loc_5687b1
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
je short loc_568873
loc_568812:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi + 01Ch]
mov edi, dword ptr [edi + 4]
mov ecx, eax
shr ecx, 5
test cl, 1
jne short loc_56886f
mov edx, dword ptr [esi]
or eax, 010h
mov ecx, esi
mov dword ptr [esi + 01Ch], eax
call dword ptr [edx + 02Ch]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_568855
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_56884d
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_568855
loc_56884d:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_568855:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov eax, dword ptr [esi + 01Ch]
mov ecx, eax
shr ecx, 5
test cl, 1
jne short loc_56886f
or eax, 010h
mov dword ptr [esi + 01Ch], eax
loc_56886f:
test edi, edi
jne short loc_568812
loc_568873:
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
mov byte ptr ds:[_ZN6CWorld12bSecondShiftE], 0
je short loc_5688dd
loc_568884:
mov esi, dword ptr [edi]
mov edx, dword ptr [esi + 01Ch]
mov edi, dword ptr [edi + 4]
shr edx, 5
test dl, 1
jne short loc_5688d9
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 030h]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_5688bf
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_5688b7
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_5688bf
loc_5688b7:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_5688bf:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov eax, dword ptr [esi + 01Ch]
mov ecx, eax
shr ecx, 5
test cl, 1
jne short loc_5688d9
or eax, 010h
mov dword ptr [esi + 01Ch], eax
loc_5688d9:
test edi, edi
jne short loc_568884
loc_5688dd:
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
mov byte ptr ds:[_ZN6CWorld12bSecondShiftE], 1
je near ptr loc_5689d2
mov bl, 0F8h
loc_5688f4:
mov esi, dword ptr [edi]
mov edx, dword ptr [esi + 01Ch]
mov edi, dword ptr [edi + 4]
shr edx, 5
test dl, 1
jne near ptr loc_568987
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 030h]
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_568933
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_56892b
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_568933
loc_56892b:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_568933:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov eax, dword ptr [esi + 01Ch]
mov ecx, eax
shr ecx, 5
test cl, 1
jne short loc_568987
or eax, 010h
mov dword ptr [esi + 01Ch], eax
test byte ptr [esi + 036h], bl
jne short loc_568987
fld dword ptr ds:[unk_8cdeec]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
call near ptr __CIpow
fld st(0)
fmul dword ptr [esi + 044h]
mov ecx, esi
fstp dword ptr [esi + 044h]
fld st(0)
fmul dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fmul dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
call near ptr sub_542dd0
mov ecx, esi
call near ptr sub_542e20
loc_568987:
test edi, edi
jne near ptr loc_5688f4
jmp short loc_5689d2
loc_568991:
test edi, edi
je short loc_5689d2
loc_568995:
mov esi, dword ptr [edi]
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 018h]
mov edi, dword ptr [edi + 4]
or edx, 020h
test eax, eax
mov dword ptr [esi + 01Ch], edx
je short loc_5689c7
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_5689bf
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_5689c7
loc_5689bf:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_5689c7:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
test edi, edi
jne short loc_568995
loc_5689d2:
push 1
mov ecx, offset g_LoadMonitor
call near ptr _ZN12CLoadMonitor8EndTimerE9ELoadType
call near ptr _ZN17CVehicleRecording30SaveOrRetrieveDataForThisFrameEv
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
push ecx
mov ecx, offset g_ikChainMan
fstp dword ptr [esp]
call near ptr sub_6186d0
call near ptr sub_5647f0
mov edi, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test edi, edi
pop ebx
je short loc_568a71
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_568a10:
mov esi, dword ptr [edi]
mov dl, byte ptr [esi + 036h]
mov edi, dword ptr [edi + 4]
and dl, 7
cmp dl, 3
jne short loc_568a6d
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZN16CPedIntelligence19ProcessAfterProcColEv
mov eax, dword ptr [esi + 0FCh]
test eax, eax
je short loc_568a6d
mov ecx, esi
mov dword ptr [esi + 0128h], eax
call near ptr _ZN4CPed19PositionAttachedPedEv
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_568a66
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_568a5e
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_568a66
loc_568a5e:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_568a66:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_568a6d:
test edi, edi
jne short loc_568a10
loc_568a71:
call near ptr _ZN9CMessages7ProcessEv
xor edi, edi
mov esi, offset _ZN6CWorld7PlayersE
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_568a80:
cmp dword ptr [esi], 0
je short loc_568a8d
push edi
mov ecx, esi
call near ptr _ZN11CPlayerInfo7ProcessEi
loc_568a8d:
add esi, 0190h
inc edi
cmp esi, offset _ZN6CWorld11ms_aSectorsE
jl short loc_568a80
call near ptr _ZN22CPedScriptedTaskRecord7ProcessEv
call near ptr _ZN10CPedGroups7ProcessEv
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and eax, 7
cmp eax, 1
jne short loc_568aba
pop edi
pop esi
jmp near ptr _ZN6CWorld16RemoveFallenPedsEv
loc_568aba:
cmp eax, 5
jne near ptr loc_56859e
pop edi
pop esi
jmp near ptr _ZN6CWorld16RemoveFallenCarsEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
