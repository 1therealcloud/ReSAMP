.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorld:near
extern _RpGeometryDestroy:near
extern _Z14RpAtomicCreatev:near
extern _Z17_rpGeometryAddRefP10RpGeometry:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern __rwPluginRegistryCopyObject:near
extern _atomicTKList:byte
public _Z13RpAtomicCloneP8RpAtomic
public loc_749e6e
public loc_749ec4
public loc_749ed4
public loc_749efa
public loc_749f17
.text segment byte public use32 'CODE'
_Z13RpAtomicCloneP8RpAtomic:
push ebx
call near ptr _Z14RpAtomicCreatev
mov ebx, eax
test ebx, ebx
jne short loc_749e6e
pop ebx
ret
loc_749e6e:
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov al, byte ptr [ebp]
push 0
mov byte ptr [ebx], al
mov cl, byte ptr [ebp + 1]
mov byte ptr [ebx + 1], cl
mov dl, byte ptr [ebp + 2]
mov byte ptr [ebx + 2], dl
mov al, byte ptr [ebp + 3]
mov byte ptr [ebx + 3], al
mov dword ptr [ebx + 4], 0
mov cl, byte ptr [ebp + 2]
push ebx
mov byte ptr [ebx + 2], cl
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov cl, byte ptr [ebx + 3]
mov eax, dword ptr [ebx + 018h]
or cl, 1
add esp, 8
mov byte ptr [ebx + 3], cl
mov esi, dword ptr [ebp + 018h]
cmp esi, eax
je short loc_749f17
test esi, esi
je short loc_749ec4
push esi
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
add esp, 4
loc_749ec4:
mov eax, dword ptr [ebx + 018h]
test eax, eax
je short loc_749ed4
push eax
call near ptr _RpGeometryDestroy
add esp, 4
loc_749ed4:
test esi, esi
mov dword ptr [ebx + 018h], esi
je short loc_749efa
mov edx, dword ptr [esi + 05Ch]
lea eax, [ebx + 01Ch]
add edx, 4
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [edx + 8]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [eax + 0Ch], edx
loc_749efa:
mov esi, dword ptr [ebx + 4]
test esi, esi
je short loc_749f17
push ebx
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_749f17
push esi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_749f17:
lea eax, [ebp + 01Ch]
lea ecx, [ebx + 01Ch]
lea esi, [ebp + 04Ch]
lea edi, [ebx + 04Ch]
mov edx, dword ptr [eax]
push ebp
mov dword ptr [ecx], edx
push ebx
mov edx, dword ptr [eax + 4]
push offset _atomicTKList
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
mov ecx, dword ptr [ebp + 048h]
mov dword ptr [ebx + 048h], ecx
mov edx, dword ptr [ebp + 06Ch]
mov ecx, 5
mov dword ptr [ebx + 06Ch], edx
rep movsd
call near ptr __rwPluginRegistryCopyObject
add esp, 0Ch
mov eax, ebx
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
