.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _ZTV26CTaskComplexLeaveCarAndDie:byte
extern _eh_handler_62f1d0:near
public _ZNK26CTaskComplexLeaveCarAndDie5CloneEv
public loc_62f226
.text segment byte public use32 'CODE'
_ZNK26CTaskComplexLeaveCarAndDie5CloneEv:
push -1
push offset _eh_handler_62f1d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 034h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_62f226
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [edi + 0Ch]
push 1
push eax
mov eax, dword ptr [edi + 014h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov dword ptr [esi], offset _ZTV26CTaskComplexLeaveCarAndDie
mov byte ptr [esi + 01Ah], 1
mov eax, esi
loc_62f226:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
