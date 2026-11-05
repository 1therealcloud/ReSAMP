.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutedlEPv:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskComplexFollowPedFootsteps:byte
extern _eh_handler_695dc0:near
public CTaskComplexFollowPedFootsteps__dtor
public loc_695dfb
public loc_695e12
.text segment byte public use32 'CODE'
CTaskComplexFollowPedFootsteps__dtor:
push -1
push offset _eh_handler_695dc0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTaskComplexFollowPedFootsteps
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], 0
je short loc_695dfb
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_695dfb:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_695e12
push eax
call near ptr _ZN11CPointRoutedlEPv
add esp, 4
mov dword ptr [esi + 018h], 0
loc_695e12:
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
