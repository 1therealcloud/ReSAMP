.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __vt__CTaskComplexSunbathe:byte
extern _eh_handler_632050:near
public CTask_86E0AC__destructor
public loc_632095
public loc_6320ac
public loc_6320c3
.text segment byte public use32 'CODE'
CTask_86E0AC__destructor:
push -1
push offset _eh_handler_632050
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset __vt__CTaskComplexSunbathe
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
lea edi, [esi + 034h]
mov dword ptr [esp + 014h], 0
je short loc_632095
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov eax, dword ptr [edi]
mov byte ptr [eax + 013Ch], 3
loc_632095:
mov al, byte ptr [esi + 0Eh]
test al, al
je short loc_6320ac
mov ecx, dword ptr [esi + 02Ch]
push ecx
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0Eh], 0
loc_6320ac:
mov al, byte ptr [esi + 0Fh]
test al, al
je short loc_6320c3
mov edx, dword ptr [esi + 030h]
push edx
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0Fh], 0
loc_6320c3:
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
