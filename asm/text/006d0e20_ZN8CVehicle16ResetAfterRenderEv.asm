.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile33CustomCarPlate_AfterRenderingStopEP17CVehicleModelInfo:near
extern _ZN17CVehicleModelInfo22ResetEditableMaterialsEP7RpClump:near
public _ZN8CVehicle16ResetAfterRenderEv
public loc_6d0e58
.text segment byte public use32 'CODE'
_ZN8CVehicle16ResetAfterRenderEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 2
push 014h
mov esi, ecx
call dword ptr [eax + 020h]
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr _ZN17CVehicleModelInfo22ResetEditableMaterialsEP7RpClump
mov eax, dword ptr [esi + 0590h]
add esp, 0Ch
test eax, eax
jne short loc_6d0e58
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push eax
mov ecx, esi
call near ptr _ZN11CAutomobile33CustomCarPlate_AfterRenderingStopEP17CVehicleModelInfo
loc_6d0e58:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
