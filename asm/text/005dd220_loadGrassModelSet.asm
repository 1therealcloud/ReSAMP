.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryLock:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z13RwFrameCreatev:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
extern _Z17RpClumpStreamReadP8RwStream:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern _Z30SetFilterModeOnAtomicsTexturesP8RpAtomic19RwTextureFilterMode:near
extern _ZN5CRGBAC2Ehhhh:near
extern aModelsGrassS:byte
extern copyAtomicGeometry_:near
extern setGeometryPreLitLum_:near
extern setGrassMaterial:near
extern sprintf:near
public loadGrassModelSet_
public loc_5dd250
public loc_5dd254
public loc_5dd29c
.text segment byte public use32 'CODE'
loadGrassModelSet_:
sub esp, 094h
push ebx
push ebp
mov ebx, ecx
push esi
sub eax, ebx
push edi
mov byte ptr [esp + 010h], 0
mov byte ptr [esp + 011h], 0
mov byte ptr [esp + 012h], 0
mov byte ptr [esp + 013h], 032h
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 014h], 4
jmp short loc_5dd254
loc_5dd250:
mov eax, dword ptr [esp + 018h]
loc_5dd254:
mov eax, dword ptr [eax + ebx*1]
push eax
lea ecx, [esp + 028h]
push offset aModelsGrassS
push ecx
call near ptr sprintf
lea edx, [esp + 030h]
push edx
push 1
push 2
xor ebp, ebp
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
add esp, 018h
test esi, esi
je short loc_5dd29c
push ebp
push ebp
push 010h
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_5dd29c
push esi
call near ptr _Z17RpClumpStreamReadP8RwStream
add esp, 4
mov ebp, eax
loc_5dd29c:
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
push ebp
call near ptr _Z14GetFirstAtomicP7RpClump
mov edi, eax
push 4
push edi
call near ptr _Z30SetFilterModeOnAtomicsTexturesP8RpAtomic19RwTextureFilterMode
push edi
call near ptr copyAtomicGeometry_
mov esi, dword ptr [edi + 018h]
push 0FFFh
push esi
call near ptr _RpGeometryLock
mov eax, dword ptr [esi + 8]
and eax, 0FFFFFFCFh
or eax, 040h
push esi
mov dword ptr [esi + 8], eax
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 024h
push 0FFh
push 0FFh
push 0FFh
push 0FFh
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr setGeometryPreLitLum_
mov ecx, dword ptr [edi + 018h]
mov edx, dword ptr [esp + 014h]
lea eax, [esp + 020h]
push eax
push offset setGrassMaterial
push ecx
mov dword ptr [esp + 02Ch], edx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
push edi
call near ptr _Z13RpAtomicCloneP8RpAtomic
push ebp
mov esi, eax
call near ptr _Z14RpClumpDestroyP7RpClump
push 2
push esi
call near ptr _Z30SetFilterModeOnAtomicsTexturesP8RpAtomic19RwTextureFilterMode
call near ptr _Z13RwFrameCreatev
push eax
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ebx], esi
add esp, 028h
add ebx, 4
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_5dd250
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 094h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
