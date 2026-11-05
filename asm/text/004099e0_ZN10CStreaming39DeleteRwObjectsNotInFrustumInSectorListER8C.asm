.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity9IsVisibleEv:near
public _ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi
public loc_409a00
public loc_409a32
public loc_409a6b
public loc_409a71
public loc_409a75
public loc_409a7c
.text segment byte public use32 'CODE'
_ZN10CStreaming39DeleteRwObjectsNotInFrustumInSectorListER8CPtrListi:
mov eax, dword ptr [esp + 4]
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
push ebp
push esi
push edi
je near ptr loc_409a75
mov ebp, dword ptr [esp + 018h]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_409a00:
mov esi, dword ptr [ebx]
cmp word ptr [esi + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je short loc_409a71
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esi + 01Ch]
test ah, 024h
jne short loc_409a6b
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_409a6b
mov ecx, esi
call near ptr _ZN7CEntity9IsVisibleEv
test al, al
je short loc_409a32
test dword ptr [esi + 01Ch], 020000h
je short loc_409a6b
loc_409a32:
movsx edi, word ptr [esi + 022h]
lea ecx, [edi + edi*4]
cmp word ptr [ecx*4 + _ZN10CStreaming16ms_aInfoForModelE], -1
je short loc_409a6b
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 020h]
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [eax + 8], 0
jne short loc_409a6b
push edi
call near ptr _ZN10CStreaming11RemoveModelEi
mov eax, dword ptr ds:[CStreaming__ms_memoryUsed]
add esp, 4
cmp eax, ebp
jl short loc_409a7c
loc_409a6b:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
loc_409a71:
test ebx, ebx
jne short loc_409a00
loc_409a75:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_409a7c:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
