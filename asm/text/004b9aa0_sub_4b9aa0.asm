.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b9aa0:near
extern aCompsexyvhclre:byte
extern g_InterestingEvents:byte
extern g_ikChainMan:byte
public sub_4b9aa0
public loc_4b9b02
public loc_4b9b04
public loc_4b9b3b
.text segment byte public use32 'CODE'
sub_4b9aa0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9aa0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [eax + 0Ch]
test esi, esi
push edi
mov edi, ecx
je short loc_4b9b3b
push esi
push 8
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4b9b02
push 041000000h
push 0
push 0
push 01388h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_4b9b04
loc_4b9b02:
xor eax, eax
loc_4b9b04:
mov ecx, dword ptr [edi]
push 0
push 3
push 01F4h
push 03E800000h
push 1
push 0
push -1
push 01388h
push esi
push ecx
push offset aCompsexyvhclre
mov ecx, offset g_ikChainMan
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
mov dword ptr [edi + 024h], eax
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_4b9b3b:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h
.text ends
end
