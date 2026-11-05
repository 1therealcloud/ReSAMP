.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E90__constructor:near
extern _TaskAllocatorPool__allocate:near
extern _eh_handler_5fb590:near
extern _vmt_CTaskAllocator_86C80C:byte
extern sub_5f7a60:near
extern sub_5fa130:near
public sub_5fb590
public loc_5fb609
public loc_5fb61c
public loc_5fb64d
.text segment byte public use32 'CODE'
sub_5fb590:
push -1
push offset _eh_handler_5fb590
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 020h]
push edi
push esi
call near ptr sub_5f7a60
add esp, 8
test al, al
je near ptr loc_5fb64d
mov al, byte ptr [esi + 02D0h]
test al, al
push 014h
jne short loc_5fb61c
call near ptr _TaskAllocatorPool__allocate
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_5fb609
push edi
mov ecx, esi
call near ptr _CTaskAllocator_870E90__constructor
pop edi
mov dword ptr [esi], offset _vmt_CTaskAllocator_86C80C
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5fb609:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5fb61c:
call near ptr _TaskAllocatorPool__allocate
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_5fb609
push edi
mov ecx, eax
call near ptr _CTaskAllocator_870E90__constructor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5fb64d:
mov eax, dword ptr [esp + 024h]
push 0
push eax
push edi
push esi
call near ptr sub_5fa130
mov ecx, dword ptr [esp + 01Ch]
add esp, 010h
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
