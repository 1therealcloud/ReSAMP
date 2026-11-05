.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CVehicleStruct__allocate:near
extern _ZN15CClumpModelInfo11SetFrameIdsEP24RwObjectNameIdAssocation:near
extern _ZN15CClumpModelInfo8SetClumpEP7RpClump:near
extern _ZN17CVehicleModelInfo15ms_vehicleDescsE:byte
extern _ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE:byte
extern _ZN17CVehicleModelInfo17CVehicleStructureC2Ev:near
extern _ZN17CVehicleModelInfo17SetCarCustomPlateEv:near
extern _ZN17CVehicleModelInfo18SetRenderPipelinesEv:near
extern _ZN17CVehicleModelInfo19PreprocessHierarchyEv:near
extern _ZN17CVehicleModelInfo24ReduceMaterialsInVehicleEv:near
extern _ZN17CVehicleModelInfo24SetAtomicRenderCallbacksEv:near
extern _eh_handler_4c95c0:near
public _ZN17CVehicleModelInfo8SetClumpEP7RpClump
public loc_4c95fd
public loc_4c95ff
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo8SetClumpEP7RpClump:
push -1
push offset _eh_handler_4c95c0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN17CVehicleModelInfo17CVehicleStructure11m_pInfoPoolE]
call near ptr _CPool_CVehicleStruct__allocate
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4c95fd
mov ecx, eax
call near ptr _ZN17CVehicleModelInfo17CVehicleStructureC2Ev
jmp short loc_4c95ff
loc_4c95fd:
xor eax, eax
loc_4c95ff:
mov dword ptr [esi + 05Ch], eax
mov eax, dword ptr [esp + 018h]
push eax
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN15CClumpModelInfo8SetClumpEP7RpClump
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo24SetAtomicRenderCallbacksEv
mov ecx, dword ptr [esi + 03Ch]
mov edx, dword ptr [ecx*4 + _ZN17CVehicleModelInfo15ms_vehicleDescsE]
push edx
mov ecx, esi
call near ptr _ZN15CClumpModelInfo11SetFrameIdsEP24RwObjectNameIdAssocation
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo18SetRenderPipelinesEv
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo19PreprocessHierarchyEv
mov ecx, esi
call near ptr _ZN17CVehicleModelInfo24ReduceMaterialsInVehicleEv
mov al, 0FFh
mov ecx, esi
mov byte ptr [esi + 02D2h], al
mov byte ptr [esi + 02D3h], al
mov byte ptr [esi + 02D4h], al
mov byte ptr [esi + 02D5h], al
call near ptr _ZN17CVehicleModelInfo17SetCarCustomPlateEv
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
