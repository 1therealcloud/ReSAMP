.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
extern _ZTV24CTaskComplexKillCriminal:byte
extern _eh_handler_68bf30:near
public _ZN24CTaskComplexKillCriminalD2Ev
public loc_68bf6c
public loc_68c010
public loc_68c01f
public loc_68c02b
.text segment byte public use32 'CODE'
_ZN24CTaskComplexKillCriminalD2Ev:
push -1
push offset _eh_handler_68bf30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
mov edi, ecx
mov dword ptr [esp + 8], edi
mov dword ptr [edi], offset _ZTV24CTaskComplexKillCriminal
mov ecx, dword ptr [edi + 0Ch]
test ecx, ecx
lea eax, [edi + 0Ch]
mov dword ptr [esp + 014h], 0
je short loc_68bf6c
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68bf6c:
mov eax, dword ptr [edi + 010h]
test eax, eax
lea esi, [edi + 010h]
je near ptr loc_68c02b
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + 054Ch], ecx
mov eax, dword ptr [esi]
and dword ptr [eax + 0470h], 0FFFFFFBFh
mov edx, dword ptr [esi]
mov dword ptr [edx + 0790h], 03F800000h
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_68c01f
mov word ptr [eax + 04A6h], 0
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 058Ch]
and byte ptr [eax + 042Ch], 0BFh
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 058Ch]
cmp dword ptr [ecx + 0460h], eax
jne short loc_68c01f
mov byte ptr [ecx + 03B9h], 2
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 058Ch]
mov byte ptr [eax + 03BAh], 1
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + 058Ch]
mov byte ptr [edx + 03D0h], 0Ah
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 058Ch]
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 010h
je short loc_68c010
push eax
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
add esp, 4
loc_68c010:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 058Ch]
and byte ptr [eax + 042Dh], 07Fh
loc_68c01f:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_68c02b
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_68c02b:
mov ecx, edi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
