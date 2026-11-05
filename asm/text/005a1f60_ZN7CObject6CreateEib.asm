.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CObject__allocate:near
extern _ZN22WaterCreatureManager_c25TryToFreeUpWaterCreaturesEi:near
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN7CEntity21SetModelIndexNoCreateEj:near
extern _ZN7CObject22TryToFreeUpTempObjectsEi:near
extern _ZN7CObject4InitEv:near
extern _ZN9CPhysicalC2Ev:near
extern _ZTV7CObject:byte
extern _eh_handler_5a1f60:near
extern g_waterCreatureMan:byte
public _ZN7CObject6CreateEib
public loc_5a1fcc
public loc_5a1fce
public loc_5a2051
public loc_5a2053
.text segment byte public use32 'CODE'
_ZN7CObject6CreateEib:
push -1
push offset _eh_handler_5a1f60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push ebx
push esi
mov byte ptr [eax + 011h], 1
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push edi
call near ptr _CPool_CObject__allocate
mov esi, eax
mov dword ptr [esp + 0Ch], esi
mov edi, dword ptr [esp + 020h]
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_5a1fcc
mov ecx, esi
call near ptr _ZN9CPhysicalC2Ev
push edi
mov ecx, esi
mov byte ptr [esp + 01Ch], 1
mov dword ptr [esi], offset _ZTV7CObject
mov dword ptr [esi + 0170h], ebx
call near ptr _ZN7CEntity21SetModelIndexNoCreateEj
mov ecx, esi
call near ptr _ZN7CObject4InitEv
mov eax, esi
jmp short loc_5a1fce
loc_5a1fcc:
xor eax, eax
loc_5a1fce:
cmp eax, ebx
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov dword ptr [esp + 018h], 0FFFFFFFFh
mov byte ptr [ecx + 011h], bl
jne short loc_5a2053
push 5
call near ptr _ZN7CObject22TryToFreeUpTempObjectsEi
add esp, 4
push 5
mov ecx, offset g_waterCreatureMan
call near ptr _ZN22WaterCreatureManager_c25TryToFreeUpWaterCreaturesEi
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
call near ptr _CPool_CObject__allocate
mov esi, eax
mov dword ptr [esp + 0Ch], esi
cmp esi, ebx
mov dword ptr [esp + 018h], 2
je short loc_5a2051
mov ecx, esi
call near ptr _ZN9CPhysicalC2Ev
push edi
mov ecx, esi
mov byte ptr [esp + 01Ch], 3
mov dword ptr [esi], offset _ZTV7CObject
mov dword ptr [esi + 0170h], ebx
call near ptr _ZN7CEntity21SetModelIndexNoCreateEj
mov ecx, esi
call near ptr _ZN7CObject4InitEv
pop edi
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5a2051:
xor eax, eax
loc_5a2053:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
