.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN6CEventnwEj:near
extern __vt__CEventAcquaintancePedRespect:byte
extern _eh_handler_5ff050:near
public CEventAcquaintancePedRespect__m40
public loc_5ff097
.text segment byte public use32 'CODE'
CEventAcquaintancePedRespect__m40:
push -1
push offset _eh_handler_5ff050
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 018h
mov edi, ecx
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_5ff097
mov eax, dword ptr [edi + 014h]
push eax
mov ecx, esi
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov dword ptr [esi], offset __vt__CEventAcquaintancePedRespect
mov eax, esi
loc_5ff097:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
