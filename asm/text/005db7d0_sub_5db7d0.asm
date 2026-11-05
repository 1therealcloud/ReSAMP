.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN9CPlantMgr21m_CloseColEntListHeadE:byte
extern unk_c03998:byte
public sub_5db7d0
public loc_5db823
public loc_5db832
public loc_5db84e
public loc_5db85a
public loc_5db866
public loc_5db886
public loc_5db88d
.text segment byte public use32 'CODE'
sub_5db7d0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
push esi
mov ecx, edi
mov dword ptr [esi], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov eax, dword ptr [eax + 02Ch]
test eax, eax
je near ptr loc_5db88d
mov ax, word ptr [eax + 4]
test ax, ax
jle near ptr loc_5db88d
movsx edi, ax
lea eax, [edi*4]
push 0
push eax
mov word ptr [esi + 8], di
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr [esi + 4], eax
add esp, 8
xor eax, eax
test edi, edi
jle short loc_5db832
loc_5db823:
mov ecx, dword ptr [esi + 4]
mov dword ptr [ecx + eax*4], 0
inc eax
cmp eax, edi
jl short loc_5db823
loc_5db832:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_5db84e
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr ds:[unk_c03998], eax
je short loc_5db866
mov dword ptr [eax + 010h], 0
jmp short loc_5db866
loc_5db84e:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
jne short loc_5db85a
mov dword ptr [eax + 0Ch], ecx
jmp short loc_5db866
loc_5db85a:
mov dword ptr [ecx + 010h], eax
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [edx + 0Ch], eax
loc_5db866:
mov ecx, dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE]
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], 0
mov dword ptr ds:[_ZN9CPlantMgr21m_CloseColEntListHeadE], esi
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_5db886
mov dword ptr [eax + 010h], esi
loc_5db886:
pop edi
mov eax, esi
pop esi
ret 4
loc_5db88d:
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
