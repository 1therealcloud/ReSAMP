.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E284__constructor:near
extern CTask_86E2B0__constructor:near
extern _Z22GetPedAttractorManagerv:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern __vt__CTaskComplexUseScriptedAttractor:byte
extern _eh_handler_638d30:near
extern sub_5ec980:near
public sub_638d30
public loc_638d8f
public loc_638dbb
public loc_638de7
public loc_638e0d
public loc_638e41
public loc_638e65
public loc_638e7b
public loc_638eca
public loc_638ee7
public loc_638ee9
.text segment byte public use32 'CODE'
sub_638d30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_638d30
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 0F9h
push edi
jg near ptr loc_638eca
je near ptr loc_638e65
sub ecx, 0F7h
je short loc_638de7
dec ecx
jne near ptr loc_638ee9
mov al, byte ptr [esi + 014h]
test al, al
je short loc_638d8f
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], 1
jmp short loc_638dbb
loc_638d8f:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 047Ch]
push 0F6h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 010h], 2
loc_638dbb:
test eax, eax
je near ptr loc_638ee7
mov ecx, dword ptr [esi + 018h]
xor edx, edx
mov dl, byte ptr [esi + 014h]
push ecx
mov ecx, eax
push edx
call near ptr CTask_86E284__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_638de7:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_638e0d
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
jne short loc_638e41
jmp near ptr loc_638ee7
loc_638e0d:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 047Ch]
push 0F6h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 4
je near ptr loc_638ee7
loc_638e41:
mov ecx, dword ptr [esi + 018h]
xor edx, edx
mov dl, byte ptr [esi + 014h]
push ecx
mov ecx, eax
push edx
call near ptr CTask_86E2B0__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_638e65:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea edi, [esi + 010h]
je short loc_638e7b
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_638e7b:
push 010h
mov byte ptr [esi + 014h], 0
mov dword ptr [esi + 018h], 0
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 018h], edi
test edi, edi
mov dword ptr [esp + 010h], 0
je short loc_638ee7
mov esi, dword ptr [esi + 0Ch]
mov ecx, edi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [edi], offset __vt__CTaskComplexUseScriptedAttractor
mov dword ptr [edi + 0Ch], esi
mov eax, edi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_638eca:
cmp ecx, 0516h
jne short loc_638ee9
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esp + 01Ch]
push eax
push ecx
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr sub_5ec980
loc_638ee7:
xor eax, eax
loc_638ee9:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h
.text ends
end
