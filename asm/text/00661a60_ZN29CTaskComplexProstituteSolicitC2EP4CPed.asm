.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV29CTaskComplexProstituteSolicit:byte
extern _eh_handler_661a60:near
public _ZN29CTaskComplexProstituteSolicitC2EP4CPed
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicitC2EP4CPed:
push -1
push offset _eh_handler_661a60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
xor edx, edx
mov dword ptr [esp + 010h], edx
mov dword ptr [esi + 01Ch], edx
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 024h], edx
mov word ptr [esi + 02Ah], dx
xor edx, edx
mov dx, word ptr [esi + 02Ch]
lea eax, [esi + 0Ch]
push eax
mov dword ptr [esi], offset _ZTV29CTaskComplexProstituteSolicit
mov dword ptr [eax], ecx
mov word ptr [esi + 028h], 0352h
and edx, 0E2C0h
or edx, 02C0h
mov word ptr [esi + 02Ch], dx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
