.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventGunShot:byte
extern _eh_handler_4ac610:near
public CEventGunShot__ctor
public loc_4ac699
.text segment byte public use32 'CODE'
CEventGunShot__ctor:
push -1
push offset _eh_handler_4ac610
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
xor edx, edx
push edi
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov ebx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
cmp ecx, edx
lea edi, [esi + 018h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [esp + 030h]
lea edi, [esi + 024h]
mov dword ptr [edi], ebx
mov ebx, dword ptr [esp + 034h]
mov dword ptr [edi + 4], ebx
mov ebx, dword ptr [esp + 038h]
mov dword ptr [edi + 8], ebx
mov bl, byte ptr [esp + 03Ch]
lea eax, [esi + 014h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esi], offset __vt__CEventGunShot
mov dword ptr [eax], ecx
mov byte ptr [esi + 030h], bl
je short loc_4ac699
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ac699:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
db 090h
.text ends
end
