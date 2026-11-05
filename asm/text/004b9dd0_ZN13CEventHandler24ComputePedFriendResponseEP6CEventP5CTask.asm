.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ:near
extern ??_7CTaskComplexUseClosestFreeScriptedAttractorRun@@6B@:byte
extern ??_7CTaskComplexUseClosestFreeScriptedAttractorSprint@@6B@:byte
extern _ZN29CTaskComplexProstituteSolicitC2EP4CPed:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _eh_handler_4b9dd0:near
public _ZN13CEventHandler24ComputePedFriendResponseEP6CEventP5CTaskS3_
public loc_4b9e4b
public loc_4b9e65
public loc_4b9ea0
public loc_4b9f1c
public loc_4b9f34
public loc_4b9f68
public loc_4b9f6a
public loc_4b9f6d
.text segment byte public use32 'CODE'
_ZN13CEventHandler24ComputePedFriendResponseEP6CEventP5CTaskS3_:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9dd0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [esp + 014h]
movsx eax, word ptr [esi + 0Eh]
cmp eax, 0105h
push edi
mov edi, ecx
jg near ptr loc_4b9ea0
je short loc_4b9e65
sub eax, 0C8h
je short loc_4b9e4b
sub eax, 03Ah
jne near ptr loc_4b9f6d
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_4b9f1c
push 0
mov ecx, eax
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4b9e4b:
mov dword ptr [edi + 024h], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4b9e65:
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je near ptr loc_4b9f68
push 0
mov ecx, esi
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
mov dword ptr [esi], offset ??_7CTaskComplexUseClosestFreeScriptedAttractorRun@@6B@
mov dword ptr [esi + 0Ch], 6
jmp near ptr loc_4b9f6a
loc_4b9ea0:
cmp eax, 0106h
je near ptr loc_4b9f34
cmp eax, 051Dh
jne near ptr loc_4b9f6d
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 047Ch]
push 051Dh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_4b9f6d
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
jne near ptr loc_4b9f6d
mov esi, dword ptr [esi + 014h]
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je short loc_4b9f1c
push esi
mov ecx, eax
call near ptr _ZN29CTaskComplexProstituteSolicitC2EP4CPed
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4b9f1c:
xor eax, eax
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4b9f34:
push 010h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 2
je short loc_4b9f68
push 0
mov ecx, esi
call near ptr ??0CTaskComplexUseClosestFreeScriptedAttractor@@QAE@XZ
mov dword ptr [esi], offset ??_7CTaskComplexUseClosestFreeScriptedAttractorSprint@@6B@
mov dword ptr [esi + 0Ch], 7
jmp short loc_4b9f6a
loc_4b9f68:
xor esi, esi
loc_4b9f6a:
mov dword ptr [edi + 024h], esi
loc_4b9f6d:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
.text ends
end
