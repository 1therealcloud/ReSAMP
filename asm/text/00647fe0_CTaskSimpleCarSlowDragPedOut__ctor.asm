.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleCarSlowDragPedOut:byte
extern _eh_handler_647fe0:near
public CTaskSimpleCarSlowDragPedOut__ctor
public loc_64803e
.text segment byte public use32 'CODE'
CTaskSimpleCarSlowDragPedOut__ctor:
push -1
push offset _eh_handler_647fe0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
mov bl, byte ptr [esp + 02Ch]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi + 014h], edi
mov edi, dword ptr [esp + 028h]
lea eax, [esi + 010h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esi], offset __vt__CTaskSimpleCarSlowDragPedOut
mov byte ptr [esi + 8], dl
mov dword ptr [esi + 0Ch], edx
mov dword ptr [eax], ecx
mov dword ptr [esi + 018h], edi
mov byte ptr [esi + 01Ch], bl
je short loc_64803e
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_64803e:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
