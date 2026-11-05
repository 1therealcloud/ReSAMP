.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_69bb80:near
extern _vmt_CTaskAllocator_870E48:byte
public _CTaskAllocator_870E48__constructor
public loc_69bbc5
.text segment byte public use32 'CODE'
_CTaskAllocator_870E48__constructor:
push -1
push offset _eh_handler_69bb80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
mov edx, dword ptr [esp + 01Ch]
lea eax, [esi + 4]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset _vmt_CTaskAllocator_870E48
mov dword ptr [eax], ecx
mov dword ptr [esi + 8], edx
je short loc_69bbc5
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_69bbc5:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
