.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV27CTaskComplexGotoDoorAndOpen:byte
extern _eh_handler_66bb20:near
public _ZN27CTaskComplexGotoDoorAndOpenC2EP7CObject
public loc_66bb7c
.text segment byte public use32 'CODE'
_ZN27CTaskComplexGotoDoorAndOpenC2EP7CObject:
push -1
push offset _eh_handler_66bb20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 0Ch], ecx
xor edx, edx
mov dword ptr [esi], offset _ZTV27CTaskComplexGotoDoorAndOpen
lea eax, [esi + 0Ch]
mov dword ptr [esi + 028h], edx
mov dword ptr [esi + 02Ch], edx
mov byte ptr [esi + 030h], dl
mov byte ptr [esi + 031h], dl
mov cl, byte ptr [esi + 034h]
and cl, 0F1h
or cl, 1
mov byte ptr [esi + 034h], cl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_66bb7c
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_66bb7c:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
.text ends
end
