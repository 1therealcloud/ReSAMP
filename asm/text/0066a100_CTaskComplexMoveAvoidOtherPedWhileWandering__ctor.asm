.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexMoveAvoidOtherPedWhileWandering:byte
extern _eh_handler_66a100:near
public CTaskComplexMoveAvoidOtherPedWhileWandering__ctor
public loc_66a19b
.text segment byte public use32 'CODE'
CTaskComplexMoveAvoidOtherPedWhileWandering__ctor:
push -1
push offset _eh_handler_66a100
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 010h], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi], offset __vt__CTaskComplexMoveAvoidOtherPedWhileWandering
lea edx, [esi + 0Ch]
mov ebx, ecx
mov ebp, dword ptr [ebx]
lea edi, [esi + 01Ch]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [edi + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [ecx]
xor eax, eax
lea edi, [esi + 028h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [ecx + 4]
mov dword ptr [edi + 4], ebx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edi + 8], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], eax
mov byte ptr [esi + 048h], al
mov byte ptr [esi + 049h], al
mov dword ptr [esi + 04Ch], eax
mov dword ptr [esi + 050h], eax
mov byte ptr [esi + 054h], al
mov byte ptr [esi + 055h], al
mov bl, byte ptr [esi + 05Ch]
mov dword ptr [esi + 058h], ecx
mov ecx, dword ptr [edx]
and bl, 0F8h
cmp ecx, eax
mov dword ptr [esp + 01Ch], eax
mov byte ptr [esi + 05Ch], bl
je short loc_66a19b
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_66a19b:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
