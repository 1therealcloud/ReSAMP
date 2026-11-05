.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CWanted16RemovePursuitCopEP7CCopPed:near
extern _ZTV25CTaskComplexPolicePursuit:byte
extern _eh_handler_68d880:near
public _ZN25CTaskComplexPolicePursuitD2Ev
public loc_68d8d3
public loc_68d8e3
.text segment byte public use32 'CODE'
_ZN25CTaskComplexPolicePursuitD2Ev:
push -1
push offset _eh_handler_68d880
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV25CTaskComplexPolicePursuit
mov edi, dword ptr [esi + 010h]
test edi, edi
mov dword ptr [esp + 014h], 0
je short loc_68d8d3
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_68d8d3
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
push edi
mov ecx, eax
call near ptr _ZN7CWanted16RemovePursuitCopEP7CCopPed
loc_68d8d3:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [esi + 014h]
je short loc_68d8e3
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68d8e3:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
