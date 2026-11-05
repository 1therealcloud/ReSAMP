.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6612c0:near
extern aCtaskcomplexpas:byte
extern g_ikChainMan:byte
extern sub_618b60:near
public CTask_86FB18__m20
public loc_66135c
public loc_661383
.text segment byte public use32 'CODE'
CTask_86FB18__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6612c0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_66135c
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0398h
jne short loc_66135c
mov ecx, dword ptr [esp + 014h]
push 041F00000h
push 0FAh
push 03E800000h
add esi, 014h
push esi
push -1
push 0
push ecx
push 0
push offset aCtaskcomplexpas
mov ecx, offset g_ikChainMan
call near ptr sub_618b60
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_661383
push 041000000h
push 0
push 0
push 0F423Fh
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_66135c:
mov esi, dword ptr [esp + 014h]
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_661383
push 01F4h
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_661383:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
