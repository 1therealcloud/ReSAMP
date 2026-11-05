.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleBeHit__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_623290:near
public CTask_86D844__clone
public loc_6232dc
public loc_6232de
.text segment byte public use32 'CODE'
CTask_86D844__clone:
push -1
push offset _eh_handler_623290
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 028h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6232dc
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 020h]
push ecx
mov ecx, dword ptr [esi + 018h]
push edx
mov edx, dword ptr [esi + 8]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleBeHit__ctor
jmp short loc_6232de
loc_6232dc:
xor eax, eax
loc_6232de:
mov cl, byte ptr [esi + 0Dh]
mov edx, dword ptr [esi + 014h]
mov esi, dword ptr [esi + 010h]
mov byte ptr [eax + 0Dh], cl
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 010h], esi
mov dword ptr [eax + 014h], edx
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
