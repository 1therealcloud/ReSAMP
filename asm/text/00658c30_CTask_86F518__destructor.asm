.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86F518:byte
extern _eh_handler_658c30:near
public CTask_86F518__destructor
public loc_658c72
public loc_658c82
public loc_658c92
.text segment byte public use32 'CODE'
CTask_86F518__destructor:
push -1
push offset _eh_handler_658c30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86F518
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_658c72
cmp dword ptr [eax], 0
je short loc_658c72
mov cl, byte ptr [eax + 5]
test cl, cl
jne short loc_658c72
mov byte ptr [eax + 4], 0
loc_658c72:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
je short loc_658c82
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_658c82:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea eax, [esi + 010h]
je short loc_658c92
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_658c92:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
