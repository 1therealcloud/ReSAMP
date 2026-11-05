.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _GeometryListInitialize:near
extern _RpGeometryDestroy:near
extern _RpGeometryStreamGetSize:near
extern _RpLightStreamGetSize:near
extern _RwCameraStreamGetSize:near
extern _RwEngineInstance:byte
extern _Z22_rwFrameListInitializeP11rwFrameListP7RwFrame:near
extern __rwFrameListDeinitialize:near
extern __rwFrameListStreamGetSize:near
extern __rwPluginRegistryGetSize:near
extern _atomicTKList:byte
extern _clumpTKList:byte
extern unk_c924d8:byte
extern unk_c924dc:byte
public _RpClumpStreamGetSize
public loc_74a606
public loc_74a63e
public loc_74a64c
public loc_74a669
public loc_74a673
public loc_74a68c
public loc_74a6ac
public loc_74a6b6
public loc_74a6da
public loc_74a6de
public loc_74a6e8
public loc_74a711
public loc_74a715
public loc_74a71f
public loc_74a748
public loc_74a74c
.text segment byte public use32 'CODE'
_RpClumpStreamGetSize:
sub esp, 010h
lea ecx, [esp + 8]
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
push esi
mov eax, dword ptr [ebx + 4]
push eax
push ecx
call near ptr _Z22_rwFrameListInitializeP11rwFrameListP7RwFrame
add esp, 8
test eax, eax
jne short loc_74a606
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a606:
lea edx, [esp + 014h]
push edx
call near ptr __rwFrameListStreamGetSize
mov ebp, eax
lea eax, [esp + 018h]
push eax
add ebp, 024h
call near ptr __rwFrameListDeinitialize
lea ecx, [esp + 014h]
xor esi, esi
push ebx
push ecx
mov dword ptr [esp + 020h], esi
call near ptr _GeometryListInitialize
add esp, 010h
test eax, eax
jne short loc_74a63e
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_74a63e:
mov eax, dword ptr [esp + 010h]
push edi
test eax, eax
mov edi, 010h
jle short loc_74a669
loc_74a64c:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [edx + esi*4]
push eax
call near ptr _RpGeometryStreamGetSize
add esp, 4
lea edi, [edi + eax*1 + 0Ch]
mov eax, dword ptr [esp + 014h]
inc esi
cmp esi, eax
jl short loc_74a64c
loc_74a669:
lea esi, [edi + ebp*1 + 0Ch]
xor edi, edi
test eax, eax
jle short loc_74a68c
loc_74a673:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + edi*4]
push ecx
call near ptr _RpGeometryDestroy
mov eax, dword ptr [esp + 018h]
add esp, 4
inc edi
cmp edi, eax
jl short loc_74a673
loc_74a68c:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_74a6ac
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr [esp + 010h], 0
loc_74a6ac:
mov eax, dword ptr [ebx + 8]
lea ebp, [ebx + 8]
cmp eax, ebp
je short loc_74a6de
loc_74a6b6:
mov ebx, dword ptr [eax]
lea edi, [eax - 040h]
push edi
push offset _atomicTKList
add esi, 028h
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea esi, [esi + eax*1 + 0Ch]
test edi, edi
je short loc_74a6da
cmp ebx, ebp
mov eax, ebx
jne short loc_74a6b6
loc_74a6da:
mov ebx, dword ptr [esp + 024h]
loc_74a6de:
mov eax, dword ptr [ebx + 010h]
lea ebp, [ebx + 010h]
cmp eax, ebp
je short loc_74a715
loc_74a6e8:
mov edx, dword ptr ds:[unk_c924dc]
mov ebx, dword ptr [eax]
mov edi, eax
add esi, 010h
sub edi, edx
sub edi, 4
push edi
call near ptr _RpLightStreamGetSize
add esp, 4
lea esi, [esi + eax*1 + 0Ch]
test edi, edi
je short loc_74a711
cmp ebx, ebp
mov eax, ebx
jne short loc_74a6e8
loc_74a711:
mov ebx, dword ptr [esp + 024h]
loc_74a715:
mov eax, dword ptr [ebx + 018h]
lea ebp, [ebx + 018h]
cmp eax, ebp
je short loc_74a74c
loc_74a71f:
mov edx, dword ptr ds:[unk_c924d8]
mov ebx, dword ptr [eax]
mov edi, eax
add esi, 010h
sub edi, edx
sub edi, 4
push edi
call near ptr _RwCameraStreamGetSize
add esp, 4
lea esi, [esi + eax*1 + 0Ch]
test edi, edi
je short loc_74a748
cmp ebx, ebp
mov eax, ebx
jne short loc_74a71f
loc_74a748:
mov ebx, dword ptr [esp + 024h]
loc_74a74c:
push ebx
push offset _clumpTKList
call near ptr __rwPluginRegistryGetSize
add esp, 8
lea eax, [esi + eax*1 + 0Ch]
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
