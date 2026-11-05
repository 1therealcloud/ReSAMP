.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventPedCollisionWithPed:byte
extern _eh_handler_4ac990:near
public CEventPedCollisionWithPed__ctor
public loc_4aca26
.text segment byte public use32 'CODE'
CEventPedCollisionWithPed__ctor:
push -1
push offset _eh_handler_4ac990
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
xor edx, edx
push edi
mov dword ptr [esp + 010h], esi
mov dword ptr [esi + 4], edx
mov byte ptr [esi + 8], dl
mov ax, word ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 030h]
mov word ptr [esi + 0Ch], ax
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 02Ch]
cmp ecx, edx
mov dword ptr [esi], offset __vt__CEventPedCollisionWithPed
mov dword ptr [esi + 014h], ecx
mov ebp, dword ptr [ebx]
lea eax, [esi + 014h]
lea edi, [esi + 018h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [edi + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [edi + 8], ebx
mov ebx, dword ptr [esp + 034h]
mov ebp, dword ptr [ebx]
lea edi, [esi + 024h]
mov dword ptr [edi], ebp
mov ebp, dword ptr [ebx + 4]
mov dword ptr [edi + 4], ebp
mov ebx, dword ptr [ebx + 8]
mov dword ptr [edi + 8], ebx
mov di, word ptr [esp + 038h]
mov word ptr [esi + 030h], di
mov di, word ptr [esp + 03Ch]
mov dword ptr [esp + 01Ch], edx
mov word ptr [esi + 032h], di
je short loc_4aca26
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4aca26:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 01Ch
db 090h,090h,090h
.text ends
end
