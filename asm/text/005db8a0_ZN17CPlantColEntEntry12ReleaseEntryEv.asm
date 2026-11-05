.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN12CPlantLocTri7ReleaseEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern unk_c03998:byte
public _ZN17CPlantColEntEntry12ReleaseEntryEv
public loc_5db8b6
public loc_5db8c5
public loc_5db8ce
public loc_5db8e2
public loc_5db8f0
public loc_5db908
public loc_5db914
public loc_5db920
public loc_5db93c
.text segment byte public use32 'CODE'
_ZN17CPlantColEntEntry12ReleaseEntryEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
xor ebx, ebx
cmp eax, ebx
je short loc_5db8e2
push edi
xor edi, edi
cmp word ptr [esi + 8], bx
jbe short loc_5db8ce
loc_5db8b6:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [eax + edi*4]
cmp ecx, ebx
je short loc_5db8c5
call near ptr _ZN12CPlantLocTri7ReleaseEv
loc_5db8c5:
movzx ecx, word ptr [esi + 8]
inc edi
cmp edi, ecx
jl short loc_5db8b6
loc_5db8ce:
mov edx, dword ptr [esi + 4]
push edx
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
mov dword ptr [esi + 4], ebx
mov word ptr [esi + 8], bx
pop edi
loc_5db8e2:
mov ecx, dword ptr [esi]
cmp ecx, ebx
je short loc_5db8f0
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], ebx
loc_5db8f0:
mov eax, dword ptr [esi + 010h]
cmp eax, ebx
jne short loc_5db908
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebx
mov dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE], eax
je short loc_5db920
mov dword ptr [eax + 010h], ebx
jmp short loc_5db920
loc_5db908:
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, ebx
jne short loc_5db914
mov dword ptr [eax + 0Ch], ebx
jmp short loc_5db920
loc_5db914:
mov dword ptr [ecx + 010h], eax
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 0Ch], ecx
loc_5db920:
mov edx, dword ptr ds:[unk_c03998]
mov dword ptr [esi + 0Ch], edx
mov dword ptr [esi + 010h], ebx
mov dword ptr ds:[unk_c03998], esi
mov eax, dword ptr [esi + 0Ch]
cmp eax, ebx
je short loc_5db93c
mov dword ptr [eax + 010h], esi
loc_5db93c:
pop esi
pop ebx
ret
db 090h
.text ends
end
