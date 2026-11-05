.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpClumpForAllCameras:near
extern _RpClumpForAllLights:near
extern _RwEngineInstance:byte
extern _RwMatrixOptimize:near
extern _WorldAddClumpAtomic:near
extern _WorldAddClumpCamera:near
extern _WorldAddClumpLight:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c9259c:byte
extern unk_c925ac:byte
public _RpWorldAddClump
public loc_751375
.text segment byte public use32 'CODE'
_RpWorldAddClump:
mov eax, dword ptr ds:[unk_c925ac]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 018h]
push esi
mov edx, dword ptr [esi + 02Ch]
push offset _WorldAddClumpAtomic
lea ebp, [eax + edi*1]
mov ebx, dword ptr [edi + 4]
lea eax, [esi + 02Ch]
lea ecx, [edi + 020h]
mov dword ptr [edi + 024h], eax
push edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax]
mov dword ptr [edx + 4], ecx
mov dword ptr [eax], ecx
mov ecx, dword ptr [esi + 024h]
inc ecx
mov dword ptr [esi + 024h], ecx
mov dword ptr [ebp], esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push esi
push offset _WorldAddClumpLight
push edi
call near ptr _RpClumpForAllLights
push esi
push offset _WorldAddClumpCamera
push edi
call near ptr _RpClumpForAllCameras
add esp, 024h
test ebx, ebx
je short loc_751375
lea eax, [ebx + 010h]
push 0
push eax
call near ptr _RwMatrixOptimize
push ebx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 0Ch
loc_751375:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9259c]
pop edi
mov eax, dword ptr [edx + ecx*1 + 8]
mov dword ptr [ebp + 4], eax
mov eax, esi
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
