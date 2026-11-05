.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_620b90:near
extern _vmt_CTask_86D868:byte
public _CTask_86D868__destructor
public loc_620bcb
.text segment byte public use32 'CODE'
_CTask_86D868__destructor:
push -1
push offset _eh_handler_620b90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _vmt_CTask_86D868
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
mov dword ptr [esp + 010h], 0
je short loc_620bcb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_620bcb:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
