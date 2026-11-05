.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86E7FC:byte
extern _eh_handler_63b850:near
public CTask_86E7FC__destructor
public loc_63b88b
public loc_63b89b
.text segment byte public use32 'CODE'
CTask_86E7FC__destructor:
push -1
push offset _eh_handler_63b850
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86E7FC
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_63b88b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63b88b:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
lea eax, [esi + 01Ch]
je short loc_63b89b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_63b89b:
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
