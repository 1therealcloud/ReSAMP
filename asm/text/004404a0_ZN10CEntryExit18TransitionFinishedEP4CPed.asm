.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__GetFading:near
extern TheCamera:byte
extern ThePaths:byte
extern TheText:byte
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _ZN10CEntryExit13ms_spawnPointE:byte
extern _ZN10CEntryExit18RequestAmbientPedsEv:near
extern _ZN10CEntryExit18WarpGangWithPlayerEP4CPed:near
extern _ZN10CEntryExit19GenerateAmbientPedsERK7CVector:near
extern _ZN10CEntryExit23RequestObjectsInFrustumEv:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CStreaming15ClearFlagForAllEj:near
extern _ZN10CStreaming22AddModelsToRequestListERK7CVectorj:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN10CStreaming26SetLoadVehiclesInLoadSceneEb:near
extern _ZN10CStreaming9LoadSceneERK7CVector:near
extern _ZN10CTimeCycle15StopExtraColourEb:near
extern _ZN10CTimeCycle16StartExtraColourEib:near
extern _ZN10CTimeCycle19FindFarClipForCoorsE7CVector:near
extern _ZN11CAudioZones6UpdateEb7CVector:near
extern _ZN11CPopulation19ManageAllPopulationEv:near
extern _ZN11CPopulation19RemoveAllRandomPedsEv:near
extern _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:near
extern _ZN11CTheScripts7ProcessEv:near
extern _ZN11CWaterLevel26FindNearestWaterAndItsFlowEv:near
extern _ZN15CEventAreaCodesC2EP4CPed:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
extern _ZN17CEntryExitManager19AddEntryExitToStackEP10CEntryExit:near
extern _ZN17CEntryExitManager21ms_numVisibleEntitiesE:byte
extern _ZN17CEntryExitManager28SetAreaCodeForVisibleObjectsEv:near
extern _ZN17CEntryExitManager30ResetAreaCodeForVisibleObjectsEv:near
extern _ZN17CEntryExitManager9DeleteOneEi:near
extern _ZN17InteriorManager_c15SetEntryExitPtrEP10CEntryExit:near
extern _ZN17InteriorManager_c6UpdateEv:near
extern _ZN18CTaskComplexFacial7StopAllEv:near
extern _ZN21CEventLeaderEntryExitC2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN4CHud11SetZoneNameEPth:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPed29GetEntityThatThisPedIsHoldingEv:near
extern _ZN5CGame12TidyUpMemoryEbb:near
extern _ZN5CGame8currAreaE:byte
extern _ZN5CText3GetEPKc:near
extern _ZN6CEventnwEj:near
extern _ZN6CTimer6ResumeEv:near
extern _ZN6CTimer7SuspendEv:near
extern _ZN7CCamera13SetFadeColourEhhh:near
extern _ZN7CCamera18RestoreWithJumpCutEv:near
extern _ZN7CCamera4FadeEfs:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed:near
extern _ZN8CGarages29CloseHideOutGaragesBeforeSaveEv:near
extern _ZN8CRubbish13SetVisibilityEb:near
extern _ZN9CColStore24AddCollisionNeededAtPosnERK7CVector:near
extern _ZN9CIplStore19AddIplsNeededAtPosnERK7CVector:near
extern _ZN9CRenderer17m_loadingPriorityE:byte
extern _ZN9CShopping16RemoveLoadedShopEv:near
extern _ZN9CShopping8LoadShopEPKc:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZTV21CEventLeaderEntryExit:byte
extern _eh_handler_4404a0:near
extern _getInteriorName:near
extern fOne:byte
extern g_interiorMan:byte
extern sub_43e990:near
extern sub_43eaf0:near
extern sub_44dcd0:near
extern unk_8595ec:byte
extern unk_96a7b8:byte
extern unk_b6f02c:byte
extern unk_b6f030:byte
extern unk_b6f034:byte
extern unk_b6f03c:byte
extern unk_b6f97c:byte
public _ZN10CEntryExit18TransitionFinishedEP4CPed
public loc_4404f7
public loc_440566
public loc_44059b
public loc_4405b8
public loc_4405e8
public loc_44063d
public loc_44063f
public loc_440678
public loc_4406ad
public loc_4406d1
public loc_440728
public loc_440753
public loc_440770
public loc_440810
public loc_440864
public loc_44088c
public loc_440899
public loc_440934
public loc_440941
public loc_4409aa
public loc_4409b1
public loc_4409ce
public loc_4409d1
public loc_4409f0
public loc_440a08
public loc_440a26
public loc_440a68
public loc_440a92
public loc_440ab3
public loc_440b19
public loc_440b1b
public loc_440b54
public loc_440b75
public loc_440b77
.text segment byte public use32 'CODE'
_ZN10CEntryExit18TransitionFinishedEP4CPed:
push -1
push offset _eh_handler_4404a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 038h
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
fld dword ptr [eax + 028h]
push ebx
fld dword ptr [eax + 024h]
mov eax, dword ptr [eax + 020h]
push ebp
fstp dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 054h]
fstp dword ptr [esp + 018h]
mov ebp, ecx
push edi
mov ecx, esi
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], eax
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
test eax, eax
je short loc_4404f7
mov ecx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov cl, byte ptr [ecx + 032h]
mov byte ptr [eax + 02Fh], cl
loc_4404f7:
test word ptr [ebp + 030h], 0202h
jne near ptr loc_440678
mov eax, dword ptr [esi + 046Ch]
mov edi, 0100h
db 085h,0C7h ; test edi, eax
jne near ptr loc_440678
lea edx, [esp + 014h]
push edx
call near ptr _ZN9CColStore24AddCollisionNeededAtPosnERK7CVector
lea eax, [esp + 018h]
push eax
call near ptr _ZN9CIplStore19AddIplsNeededAtPosnERK7CVector
mov al, byte ptr ds:[unk_96a7b8]
add esp, 8
test al, al
je short loc_440566
lea ecx, [esp + 014h]
push 020h
push ecx
mov byte ptr ds:[_ZN9CRenderer17m_loadingPriorityE], 0
call near ptr _ZN10CStreaming22AddModelsToRequestListERK7CVectorj
mov ecx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
add esp, 8
call near ptr _ZN10CEntryExit23RequestObjectsInFrustumEv
lea edx, [esp + 014h]
push edx
mov ecx, offset ThePaths
call near ptr sub_44dcd0
loc_440566:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE]
sub eax, 0
je short loc_4405e8
dec eax
je short loc_44059b
dec eax
jne near ptr loc_4406ad
mov ecx, offset TheCamera
call near ptr CCamera__GetFading
test al, al
jne near ptr loc_440b75
mov dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE], 3
jmp near ptr loc_4406ad
loc_44059b:
mov eax, dword ptr [esi + 047Ch]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_4405b8
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03A4h
je near ptr loc_440b54
loc_4405b8:
push 0
push 0
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push 0
push 03F800000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
mov dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE], 2
jmp near ptr loc_440b54
loc_4405e8:
call near ptr _ZN17CEntryExitManager28SetAreaCodeForVisibleObjectsEv
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE], 1
movzx ecx, byte ptr [eax + 032h]
push esi
mov dword ptr ds:[_ZN5CGame8currAreaE], ecx
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov edi, eax
add esp, 4
test edi, edi
je near ptr loc_440b75
push 010h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 058h], eax
test eax, eax
mov dword ptr [esp + 050h], 2
je short loc_44063d
push esi
mov ecx, eax
call near ptr _ZN21CEventLeaderEntryExitC2Ev
jmp short loc_44063f
loc_44063d:
xor eax, eax
loc_44063f:
push eax
or ebx, 0FFFFFFFFh
push esi
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 058h], ebx
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea edx, [esp + 034h]
push edx
lea ecx, [edi + 030h]
mov dword ptr [esp + 054h], 3
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 034h]
mov dword ptr [esp + 050h], ebx
call near ptr _ZN16CEventGroupEventD2Ev
jmp near ptr loc_440b75
loc_440678:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE]
sub eax, 0
je near ptr loc_440ab3
sub eax, 2
je near ptr loc_440a92
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
movzx ecx, byte ptr [eax + 032h]
mov dword ptr ds:[_ZN5CGame8currAreaE], ecx
mov dword ptr ds:[_ZN17CEntryExitManager21ms_numVisibleEntitiesE], 0
mov edi, 0100h
loc_4406ad:
mov eax, dword ptr [esi + 058Ch]
test eax, eax
mov dl, byte ptr ds:[_ZN5CGame8currAreaE]
mov byte ptr [esi + 02Fh], dl
je short loc_4406d1
test dword ptr [esi + 046Ch], edi
je short loc_4406d1
mov cl, byte ptr ds:[_ZN5CGame8currAreaE]
mov byte ptr [eax + 02Fh], cl
loc_4406d1:
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
neg edx
sbb edx, edx
and edx, ebp
push ebp
mov dword ptr [esi + 078Ch], edx
call near ptr _ZN17CEntryExitManager19AddEntryExitToStackEP10CEntryExit
mov ebx, dword ptr [esi + 0474h]
or ebx, 04000000h
push 0
mov dword ptr [esi + 0474h], ebx
call near ptr _ZN4CPad6GetPadEi
and byte ptr [eax + 010Eh], 0F7h
push esi
call near ptr _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed
add esp, 0Ch
test byte ptr [ebp + 031h], 2
je short loc_440728
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
and byte ptr [eax + 031h], 0DFh
mov al, 1
jmp near ptr loc_440b77
loc_440728:
mov eax, dword ptr ds:[unk_b6f03c]
fld dword ptr [esp + 01Ch]
test eax, eax
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
je short loc_440753
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr ds:[unk_b6f03c]
fstp dword ptr [edx + 034h]
mov eax, dword ptr ds:[unk_b6f03c]
fstp dword ptr [eax + 038h]
jmp short loc_440770
loc_440753:
mov edx, dword ptr [esp + 018h]
fstp st(0)
mov eax, dword ptr [esp + 01Ch]
fstp st(0)
mov dword ptr ds:[unk_b6f02c], ecx
mov dword ptr ds:[unk_b6f030], edx
mov dword ptr ds:[unk_b6f034], eax
loc_440770:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera18RestoreWithJumpCutEv
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
push 1
mov dword ptr [ecx + 8], edx
call near ptr _ZN11CAudioZones6UpdateEb7CVector
add esp, 010h
call near ptr _ZN11CWaterLevel26FindNearestWaterAndItsFlowEv
call near ptr _ZN8CGarages29CloseHideOutGaragesBeforeSaveEv
call near ptr _ZN17CEntryExitManager30ResetAreaCodeForVisibleObjectsEv
push ebp
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c15SetEntryExitPtrEP10CEntryExit
call near ptr _ZN11CPopulation19RemoveAllRandomPedsEv
mov ecx, ebp
call near ptr _ZN10CEntryExit18RequestAmbientPedsEv
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
call near ptr _ZN6CTimer7SuspendEv
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_440810
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN10CTimeCycle19FindFarClipForCoorsE7CVector
fstp dword ptr [esp + 064h]
mov edx, dword ptr [esp + 064h]
mov eax, dword ptr ds:[unk_b6f97c]
push edx
push eax
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
add esp, 014h
loc_440810:
mov ecx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
call near ptr _ZN10CEntryExit23RequestObjectsInFrustumEv
lea ecx, [esp + 014h]
push ecx
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 8
lea edx, [esp + 014h]
push edx
mov ecx, ebp
call near ptr _ZN10CEntryExit19GenerateAmbientPedsERK7CVector
mov ecx, offset g_interiorMan
call near ptr _ZN17InteriorManager_c6UpdateEv
test al, al
je short loc_440864
push 0
call near ptr _ZN10CStreaming26SetLoadVehiclesInLoadSceneEb
lea eax, [esp + 018h]
push eax
call near ptr _ZN10CStreaming9LoadSceneERK7CVector
push 1
call near ptr _ZN10CStreaming26SetLoadVehiclesInLoadSceneEb
add esp, 0Ch
loc_440864:
call near ptr _ZN6CTimer6ResumeEv
push 020h
call near ptr _ZN10CStreaming15ClearFlagForAllEj
mov ecx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov al, byte ptr [ecx + 033h]
add esp, 4
test al, al
push 0
ja short loc_44088c
call near ptr _ZN10CTimeCycle15StopExtraColourEb
add esp, 4
jmp short loc_440899
loc_44088c:
movzx edx, al
dec edx
push edx
call near ptr _ZN10CTimeCycle16StartExtraColourEib
add esp, 8
loc_440899:
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
xor ecx, ecx
mov cl, byte ptr [eax + 030h]
and ecx, 0FFFFFF01h
push ecx
call near ptr _ZN8CRubbish13SetVisibilityEb
mov eax, dword ptr [esi + 046Ch]
add esp, 4
db 085h,0C7h ; test edi, eax
je near ptr loc_440941
mov edi, dword ptr [esi + 058Ch]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [edi]
mov ebp, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 018h]
mov ecx, edi
mov dword ptr [esp + 028h], edx
call dword ptr [eax + 0D4h]
fld dword ptr [esp + 028h]
fsub dword ptr ds:[fOne]
mov edx, dword ptr [edi]
push 0
sub esp, 0Ch
faddp st(1), st(0)
mov eax, esp
mov dword ptr [eax], ebp
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call dword ptr [edx + 038h]
mov edx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
fld dword ptr [edx + 02Ch]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esp + 058h]
je short loc_440934
mov eax, dword ptr [esp + 058h]
push eax
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
mov ebp, dword ptr [esp + 010h]
jmp short loc_4409b1
loc_440934:
mov ecx, dword ptr [esp + 058h]
mov ebp, dword ptr [esp + 010h]
mov dword ptr [edi + 010h], ecx
jmp short loc_4409b1
loc_440941:
mov ecx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
lea edx, [esp + 014h]
push edx
call near ptr sub_43eaf0
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esi]
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
mov ecx, esi
call dword ptr [eax + 038h]
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
fld dword ptr [eax + 02Ch]
fmul dword ptr ds:[unk_8595ec]
fst dword ptr [esi + 0558h]
mov ecx, dword ptr [esi + 0558h]
mov dword ptr [esp + 058h], ecx
fstp dword ptr [esi + 055Ch]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_4409aa
mov edx, dword ptr [esp + 058h]
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
jmp short loc_4409b1
loc_4409aa:
mov eax, dword ptr [esp + 058h]
mov dword ptr [esi + 010h], eax
loc_4409b1:
push 1
push 03F800000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4409ce
add eax, 030h
jmp short loc_4409d1
loc_4409ce:
lea eax, [esi + 4]
loc_4409d1:
push esi
push eax
call near ptr _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
mov ecx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov ax, word ptr [ecx + 030h]
add esp, 8
test al, 010h
je short loc_4409f0
call near ptr _ZN9CShopping16RemoveLoadedShopEv
jmp short loc_440a08
loc_4409f0:
test al, 8
je short loc_440a08
push ebp
call near ptr _ZN9CShopping8LoadShopEPKc
mov eax, dword ptr [ebp + 038h]
add esp, 4
test eax, eax
je short loc_440a08
or byte ptr [ebp + 030h], 010h
loc_440a08:
call near ptr _ZN11CPopulation19ManageAllPopulationEv
call near ptr _ZN11CTheScripts7ProcessEv
mov edx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
test byte ptr [edx + 031h], 1
je short loc_440a26
push esi
mov ecx, ebp
call near ptr _ZN10CEntryExit18WarpGangWithPlayerEP4CPed
loc_440a26:
push esi
mov ecx, ebp
call near ptr sub_43e990
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
and byte ptr [eax + 031h], 0DFh
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
test byte ptr [eax + 031h], 080h
je short loc_440a68
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
sub eax, dword ptr [ecx]
mov ecx, eax
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
push edx
call near ptr _ZN17CEntryExitManager9DeleteOneEi
add esp, 4
loc_440a68:
mov esi, dword ptr [esi + 047Ch]
push 3
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, eax
call near ptr _ZN18CTaskComplexFacial7StopAllEv
push 1
push 1
call near ptr _ZN5CGame12TidyUpMemoryEbb
add esp, 8
mov al, 1
jmp near ptr loc_440b77
loc_440a92:
mov ecx, offset TheCamera
call near ptr CCamera__GetFading
test al, al
jne near ptr loc_440b75
mov dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE], 3
jmp near ptr loc_440b75
loc_440ab3:
push 0
push 0
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera13SetFadeColourEhhh
push 0
push 03F000000h
mov ecx, offset TheCamera
call near ptr _ZN7CCamera4FadeEfs
push esi
mov dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE], 2
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebx, eax
add esp, 4
test ebx, ebx
je short loc_440b54
push 010h
call near ptr _ZN6CEventnwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 058h], edi
test edi, edi
mov dword ptr [esp + 050h], 0
je short loc_440b19
push esi
mov ecx, edi
call near ptr _ZN15CEventAreaCodesC2EP4CPed
mov dword ptr [edi], offset _ZTV21CEventLeaderEntryExit
jmp short loc_440b1b
loc_440b19:
xor edi, edi
loc_440b1b:
push edi
push esi
lea ecx, [esp + 028h]
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 020h]
push ecx
lea ecx, [ebx + 030h]
mov dword ptr [esp + 054h], 1
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 020h]
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
loc_440b54:
mov ecx, ebp
call near ptr _getInteriorName
test eax, eax
je short loc_440b75
push 1
mov ecx, offset TheText
push eax
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud11SetZoneNameEPth
add esp, 8
loc_440b75:
xor al, al
loc_440b77:
mov ecx, dword ptr [esp + 048h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 044h
ret 4
db 090h,090h,090h,090h
.text ends
end
