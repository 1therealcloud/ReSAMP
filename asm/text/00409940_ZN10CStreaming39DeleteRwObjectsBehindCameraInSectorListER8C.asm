.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern _Z13FindPlayerPedi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public _ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi
public loc_409953
public loc_4099c2
public loc_4099c8
public loc_4099cc
public loc_4099d2
.text segment byte public use32 'CODE'
_ZN10CStreaming39DeleteRwObjectsBehindCameraInSectorListER8CPtrListi:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
push esi
push edi
je short loc_4099cc
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_409953:
mov esi, dword ptr [ebx]
cmp word ptr [esi + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je short loc_4099c8
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esi + 01Ch]
test ah, 024h
jne short loc_4099c2
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_4099c2
movsx edi, word ptr [esi + 022h]
lea ecx, [edi + edi*4]
cmp word ptr [ecx*4 + _ZN10CStreaming16ms_aInfoForModelE], -1
je short loc_4099c2
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0584h]
add esp, 4
cmp ecx, esi
je short loc_4099c2
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 020h]
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [eax + 8], 0
jne short loc_4099c2
push edi
call near ptr _ZN10CStreaming11RemoveModelEi
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr ds:[CStreaming__ms_memoryUsed]
add esp, 4
cmp eax, ecx
jl short loc_4099d2
loc_4099c2:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_4099c8:
test ebx, ebx
jne short loc_409953
loc_4099cc:
pop edi
pop esi
xor al, al
pop ebx
ret
loc_4099d2:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
