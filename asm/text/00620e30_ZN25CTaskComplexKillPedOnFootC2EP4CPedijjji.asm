.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV25CTaskComplexKillPedOnFoot:byte
extern _eh_handler_620e30:near
public _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
public loc_620ead
.text segment byte public use32 'CODE'
_ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:
push -1
push offset _eh_handler_620e30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov al, byte ptr [esi + 0Ch]
mov ecx, dword ptr [esp + 018h]
and al, 08Fh
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 020h]
or al, 4
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [esp + 024h]
lea eax, [esi + 010h]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], ecx
mov cl, byte ptr [esp + 02Ch]
mov byte ptr [esi + 020h], cl
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi], offset _ZTV25CTaskComplexKillPedOnFoot
mov dword ptr [esi + 02Ch], edx
mov dword ptr [esi + 030h], edx
mov byte ptr [esi + 034h], dl
mov byte ptr [esi + 035h], dl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_620ead
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_620ead:
mov al, byte ptr [esi + 0Ch]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esp + 8]
and al, 0F7h
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi + 024h], edx
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
