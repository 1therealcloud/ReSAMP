.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_69c2d0:near
extern _vmt_CTaskAllocator_870E30:byte
extern _vmt_CTaskAllocator_870E60:byte
public _CTaskAllocator_870E60__destructor
public loc_69c30b
public loc_69c31b
.text segment byte public use32 'CODE'
_CTaskAllocator_870E60__destructor:
push -1
push offset _eh_handler_69c2d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _vmt_CTaskAllocator_870E60
mov ecx, dword ptr [esi + 4]
test ecx, ecx
lea eax, [esi + 4]
mov dword ptr [esp + 010h], 0
je short loc_69c30b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_69c30b:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
je short loc_69c31b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_69c31b:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _vmt_CTaskAllocator_870E30
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
