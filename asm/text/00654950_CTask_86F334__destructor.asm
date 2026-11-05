.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutedlEPv:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTask_86F334:byte
extern _eh_handler_654950:near
public CTask_86F334__destructor
public loc_65498b
public loc_65499b
public loc_6549ab
.text segment byte public use32 'CODE'
CTask_86F334__destructor:
push -1
push offset _eh_handler_654950
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_86F334
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_65498b
push eax
call near ptr _ZN11CPointRoutedlEPv
add esp, 4
loc_65498b:
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_65499b
push eax
call near ptr _ZN11CPointRoutedlEPv
add esp, 4
loc_65499b:
mov ecx, dword ptr [esi + 038h]
test ecx, ecx
lea eax, [esi + 038h]
je short loc_6549ab
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6549ab:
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
