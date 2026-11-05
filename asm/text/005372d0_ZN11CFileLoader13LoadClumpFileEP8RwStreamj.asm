.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpClumpCreatev:near
extern _Z13RwFrameCreatev:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z15RwFrameAddChildP7RwFrameS0_:near
extern _Z17RpClumpStreamReadP8RwStream:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN16CCollisionPlugin12SetModelInfoEP15CClumpModelInfo:near
extern _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv:near
extern _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv:near
extern __rwFrameCloneAndLinkClones:near
extern dummy_537290:near
public _ZN11CFileLoader13LoadClumpFileEP8RwStreamj
public loc_537321
public loc_53736d
public loc_53737c
public loc_5373a5
public loc_5373c3
public loc_5373db
public loc_5373e2
.text segment byte public use32 'CODE'
_ZN11CFileLoader13LoadClumpFileEP8RwStreamj:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [esi]
push edi
mov ecx, esi
mov dword ptr [esp + 018h], esi
call dword ptr [eax + 010h]
cmp al, 6
sete bl
test byte ptr [esi + 013h], 2
je near ptr loc_53737c
call near ptr _Z13RpClumpCreatev
mov ebx, eax
call near ptr _Z13RwFrameCreatev
mov edi, dword ptr [esp + 014h]
push 0
push 0
mov ebp, eax
push 010h
push edi
mov dword ptr [ebx + 4], ebp
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_53736d
loc_537321:
push edi
call near ptr _Z17RpClumpStreamReadP8RwStream
mov esi, eax
add esp, 4
test esi, esi
je near ptr loc_5373e2
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr __rwFrameCloneAndLinkClones
push eax
push ebp
call near ptr _Z15RwFrameAddChildP7RwFrameS0_
push ebx
push offset dummy_537290
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push esi
call near ptr _Z14RpClumpDestroyP7RpClump
push 0
push 0
push 010h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 02Ch
test eax, eax
jne short loc_537321
mov esi, dword ptr [esp + 018h]
loc_53736d:
mov edx, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [edx + 040h]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_53737c:
mov edi, dword ptr [esp + 014h]
push 0
push 0
push 010h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_5373e2
test bl, bl
je short loc_5373a5
push esi
call near ptr _ZN16CCollisionPlugin12SetModelInfoEP15CClumpModelInfo
add esp, 4
call near ptr _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv
loc_5373a5:
push edi
call near ptr _Z17RpClumpStreamReadP8RwStream
add esp, 4
test bl, bl
mov edi, eax
je short loc_5373c3
push 0
call near ptr _ZN16CCollisionPlugin12SetModelInfoEP15CClumpModelInfo
add esp, 4
call near ptr _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv
loc_5373c3:
test edi, edi
je short loc_5373e2
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 040h]
cmp ebp, 01FCh
jne short loc_5373db
mov byte ptr [esi + 04Ch], 2
loc_5373db:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_5373e2:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
