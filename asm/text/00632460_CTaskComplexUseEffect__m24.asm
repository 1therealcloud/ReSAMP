.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN20CPedAttractorManager24RegisterPedWithAttractorEP4CPedP9C2dEffectP7CEntityi:near
extern _ZN5CTasknwEj:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_632460:near
extern sub_5ec500:near
extern sub_6f9f60:near
public CTaskComplexUseEffect__m24
public loc_63248a
public loc_63249c
public loc_6324ac
public loc_6324cc
public loc_6324de
public loc_6324e8
public loc_6324f8
public loc_632519
public loc_632558
.text segment byte public use32 'CODE'
CTaskComplexUseEffect__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_632460
push eax
mov dword ptr fs:[0], esp
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
push edi
lea edi, [esi + 018h]
je short loc_63248a
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63248a:
mov ebp, dword ptr [esp + 01Ch]
test ebp, ebp
mov dword ptr [edi], ebp
je short loc_63249c
push edi
mov ecx, ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63249c:
mov al, byte ptr [esi + 020h]
test al, al
je short loc_6324ac
mov dword ptr [esi + 014h], 0
jmp short loc_6324f8
loc_6324ac:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_6324cc
mov eax, dword ptr [esi + 0Ch]
push eax
call near ptr sub_6f9f60
add esp, 4
test eax, eax
jge short loc_6324cc
mov dword ptr [esi + 014h], 0
jmp short loc_6324f8
loc_6324cc:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_6324de
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 0Ch]
push ecx
push eax
push edx
jmp short loc_6324e8
loc_6324de:
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 0Ch]
push eax
push 0
push ecx
loc_6324e8:
push ebp
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr _ZN20CPedAttractorManager24RegisterPedWithAttractorEP4CPedP9C2dEffectP7CEntityi
mov dword ptr [esi + 014h], eax
loc_6324f8:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_632519
push ebp
call near ptr sub_5ec500
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_632519:
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_632558
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV15CTaskSimpleNone
mov eax, esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 4
loc_632558:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebp
add esp, 0Ch
ret 4
db 090h,090h
.text ends
end
