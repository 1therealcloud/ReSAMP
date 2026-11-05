.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence16FlushImmediatelyEb:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public _ZN4CPed8TeleportE7CVectorh
public loc_5e413a
public loc_5e4147
public loc_5e4174
public loc_5e4189
public loc_5e41aa
.text segment byte public use32 'CODE'
_ZN4CPed8TeleportE7CVectorh:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0598h]
test eax, eax
push edi
je short loc_5e413a
cmp eax, 1
je short loc_5e413a
mov eax, dword ptr [esi + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_5e4147
loc_5e413a:
mov ecx, dword ptr [esi + 047Ch]
push 1
call near ptr _ZN16CPedIntelligence16FlushImmediatelyEb
loc_5e4147:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi + 014h]
add esp, 4
test eax, eax
je short loc_5e4174
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 038h], edx
jmp short loc_5e4189
loc_5e4174:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
loc_5e4189:
mov ecx, dword ptr [esi + 046Ch]
and ecx, 0FFFFFFFEh
lea edi, [esi + 0DCh]
mov dword ptr [esi + 046Ch], ecx
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5e41aa
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5e41aa:
push esi
mov dword ptr [edi], 0
call near ptr _ZN6CWorld3AddEP7CEntity
lea eax, [esi + 044h]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 4], edx
add esi, 050h
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
mov dword ptr [esi], edx
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
add esp, 4
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 4], eax
pop edi
mov dword ptr [esi + 8], ecx
pop esi
ret 010h
db 090h,090h,090h,090h
.text ends
end
