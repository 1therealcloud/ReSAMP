.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AtomicSync:near
extern _RwEngineInstance:byte
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _atomicTKList:byte
extern unk_c924ac:byte
public _Z14RpAtomicCreatev
public loc_749c7c
public loc_749cd5
.text segment byte public use32 'CODE'
_Z14RpAtomicCreatev:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c924ac]
push ebx
push esi
mov edx, dword ptr [ecx + eax*1]
push 030014h
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor ebx, ebx
add esp, 8
cmp esi, ebx
jne short loc_749c7c
pop esi
xor eax, eax
pop ebx
ret
loc_749c7c:
push ebx
push esi
mov byte ptr [esi], 1
mov byte ptr [esi + 1], bl
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 010h], offset _AtomicSync
mov dword ptr [esi + 014h], ebx
mov byte ptr [esi + 2], 5
mov byte ptr [esi + 3], 1
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov al, byte ptr [esi + 3]
add esp, 8
or al, 1
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 3], al
mov eax, offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
mov ecx, eax
mov dword ptr [esi + 028h], ebx
test ecx, ecx
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ebx
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 034h], ebx
mov dword ptr [esi + 048h], eax
jne short loc_749cd5
mov dword ptr [esi + 048h], eax
loc_749cd5:
mov eax, 03F800000h
push esi
mov dword ptr [esi + 054h], eax
mov dword ptr [esi + 058h], eax
lea eax, [esi + 064h]
push offset _atomicTKList
mov word ptr [esi + 050h], bx
mov word ptr [esi + 052h], bx
mov dword ptr [esi + 05Ch], ebx
mov dword ptr [esi + 04Ch], 3
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 040h], ebx
mov dword ptr [esi + 03Ch], ebx
mov dword ptr [esi + 06Ch], ebx
mov dword ptr [eax], eax
mov dword ptr [esi + 068h], eax
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
