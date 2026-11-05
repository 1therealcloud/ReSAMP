.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV19CTaskComplexPartner:byte
extern _eh_handler_681e70:near
public _ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector
public loc_681ef7
.text segment byte public use32 'CODE'
_ZN19CTaskComplexPartnerC2EPcP4CPedhfhi7CVector:
push -1
push offset _eh_handler_681e70
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov bl, byte ptr [esp + 028h]
mov edi, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 024h]
mov byte ptr [esi + 058h], bl
mov bl, byte ptr [esp + 030h]
mov byte ptr [esi + 05Dh], bl
mov bl, byte ptr [esp + 034h]
mov dword ptr [esi + 03Ch], edi
mov byte ptr [esi + 05Bh], bl
mov ebx, dword ptr [esp + 038h]
lea edi, [esi + 040h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 03Ch]
xor edx, edx
cmp ecx, edx
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 040h]
lea eax, [esi + 038h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esi], offset _ZTV19CTaskComplexPartner
mov dword ptr [eax], ecx
mov dword ptr [edi + 8], ebx
mov byte ptr [esi + 059h], 1
mov byte ptr [esi + 05Ch], dl
mov byte ptr [esi + 05Ah], 0FFh
mov byte ptr [esi + 06Eh], dl
mov byte ptr [esi + 05Eh], dl
je short loc_681ef7
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_681ef7:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 024h
db 090h,090h,090h
.text ends
end
