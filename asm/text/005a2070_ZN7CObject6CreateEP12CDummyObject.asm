.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CObject__allocate:near
extern _ZN22WaterCreatureManager_c25TryToFreeUpWaterCreaturesEi:near
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN7CObject22TryToFreeUpTempObjectsEi:near
extern _ZN7CObjectC2EP12CDummyObject:near
extern _eh_handler_5a2070:near
extern g_waterCreatureMan:byte
public _ZN7CObject6CreateEP12CDummyObject
public loc_5a20b9
public loc_5a20bb
public loc_5a211a
public loc_5a211c
.text segment byte public use32 'CODE'
_ZN7CObject6CreateEP12CDummyObject:
push -1
push offset _eh_handler_5a2070
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov byte ptr [eax + 011h], 1
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push esi
call near ptr _CPool_CObject__allocate
mov dword ptr [esp + 4], eax
test eax, eax
mov esi, dword ptr [esp + 018h]
mov dword ptr [esp + 010h], 0
je short loc_5a20b9
push esi
mov ecx, eax
call near ptr _ZN7CObjectC2EP12CDummyObject
jmp short loc_5a20bb
loc_5a20b9:
xor eax, eax
loc_5a20bb:
test eax, eax
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov byte ptr [ecx + 011h], 0
jne short loc_5a211c
push 5
call near ptr _ZN7CObject22TryToFreeUpTempObjectsEi
add esp, 4
push 5
mov ecx, offset g_waterCreatureMan
call near ptr _ZN22WaterCreatureManager_c25TryToFreeUpWaterCreaturesEi
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
call near ptr _CPool_CObject__allocate
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_5a211a
push esi
mov ecx, eax
call near ptr _ZN7CObjectC2EP12CDummyObject
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5a211a:
xor eax, eax
loc_5a211c:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
