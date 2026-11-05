.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexEnterCarD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86EB6C:byte
extern _eh_handler_6404d0:near
public _CTask_86EB6C__destructor
public loc_64050b
.text segment byte public use32 'CODE'
_CTask_86EB6C__destructor:
push -1
push offset _eh_handler_6404d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86EB6C
mov ecx, dword ptr [esi + 050h]
test ecx, ecx
lea eax, [esi + 050h]
mov dword ptr [esp + 010h], 0
je short loc_64050b
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_64050b:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexEnterCarD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
