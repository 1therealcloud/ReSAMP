.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutenwEj:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexFollowPedFootsteps:byte
extern _eh_handler_694e20:near
public _ZN30CTaskComplexFollowPedFootstepsC2EP4CPed
public loc_694e84
public loc_694e9a
public loc_694e9c
public loc_694ea9
.text segment byte public use32 'CODE'
_ZN30CTaskComplexFollowPedFootstepsC2EP4CPed:
push -1
push offset _eh_handler_694e20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
lea eax, [esi + 0Ch]
mov dword ptr [esi], offset __vt__CTaskComplexFollowPedFootsteps
mov dword ptr [eax], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and byte ptr [esi + 01Eh], 0FEh
test ecx, ecx
mov dword ptr [esp + 010h], 0
mov dword ptr [esi + 010h], edx
mov dword ptr [esi + 014h], 0
mov dword ptr [esi + 018h], 0
mov word ptr [esi + 01Ch], 4
je short loc_694e84
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_694e84:
push 064h
call near ptr _ZN11CPointRoutenwEj
add esp, 4
test eax, eax
je short loc_694e9a
mov dword ptr [eax], 0
jmp short loc_694e9c
loc_694e9a:
xor eax, eax
loc_694e9c:
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_694ea9
mov dword ptr [eax], 0
loc_694ea9:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h
.text ends
end
