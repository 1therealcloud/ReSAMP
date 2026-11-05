.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _ZN10CMemoryMgr14InitScratchPadEv:near
extern _ZN10CMemoryMgr14LockScratchPadEv:near
extern _ZN10CMemoryMgr17ReleaseScratchPadEv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN18CVisibilityPlugins27ClearClumpForAllAtomicsFlagEP7RpClumpi:near
extern _ZN6CTimer22GetCurrentTimeInCyclesEv:near
extern _ZN6CTimer23GetCyclesPerMillisecondEv:near
extern sub_4c8b60:near
public _ZN17CVehicleModelInfo24ReduceMaterialsInVehicleEv
public loc_4c8c30
public loc_4c8c54
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo24ReduceMaterialsInVehicleEv:
sub esp, 0Ch
push ebp
push esi
push edi
mov edi, ecx
mov ebp, dword ptr [edi + 01Ch]
call near ptr _ZN10CMemoryMgr14LockScratchPadEv
call near ptr _ZN10CMemoryMgr14InitScratchPadEv
push 0
push 050h
mov dword ptr [esp + 01Ch], 014h
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], 0
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
lea eax, [esp + 014h]
push eax
push offset sub_4c8b60
push ebp
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov eax, dword ptr [edi + 05Ch]
mov cl, byte ptr [eax + 030Ch]
add esp, 014h
xor esi, esi
test cl, cl
jle short loc_4c8c54
push ebx
mov ebx, 02F4h
nop
loc_4c8c30:
mov edx, dword ptr [ebx + eax*1]
lea ecx, [esp + 010h]
push ecx
push edx
call near ptr sub_4c8b60
mov eax, dword ptr [edi + 05Ch]
movsx ecx, byte ptr [eax + 030Ch]
add esp, 8
inc esi
add ebx, 4
cmp esi, ecx
jl short loc_4c8c30
pop ebx
loc_4c8c54:
call near ptr _ZN6CTimer22GetCurrentTimeInCyclesEv
call near ptr _ZN6CTimer23GetCyclesPerMillisecondEv
lea edx, [esp + 0Ch]
push edx
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
call near ptr _ZN10CMemoryMgr17ReleaseScratchPadEv
push 02000h
push ebp
call near ptr _ZN18CVisibilityPlugins27ClearClumpForAllAtomicsFlagEP7RpClumpi
add esp, 0Ch
pop edi
pop esi
pop ebp
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
