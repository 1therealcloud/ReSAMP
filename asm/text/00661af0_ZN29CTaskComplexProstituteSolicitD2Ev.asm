.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV29CTaskComplexProstituteSolicit:byte
extern _eh_handler_661af0:near
public _ZN29CTaskComplexProstituteSolicitD2Ev
public loc_661b4c
public loc_661b61
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicitD2Ev:
push -1
push offset _eh_handler_661af0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push edi
mov edi, ecx
mov dword ptr [esp + 4], edi
mov dword ptr [edi], offset _ZTV29CTaskComplexProstituteSolicit
push -1
mov dword ptr [esp + 014h], 0
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je short loc_661b61
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 0A4h]
test ecx, ecx
push esi
lea esi, [eax + 0A4h]
je short loc_661b4c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_661b4c:
xor eax, eax
mov ax, word ptr [edi + 02Ch]
test ah, 1
pop esi
je short loc_661b61
and eax, 0FEFFh
mov word ptr [edi + 02Ch], ax
loc_661b61:
mov ecx, edi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
