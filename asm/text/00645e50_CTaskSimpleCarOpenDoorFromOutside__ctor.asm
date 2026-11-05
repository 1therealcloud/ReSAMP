.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleCarOpenDoorFromOutside:byte
extern _eh_handler_645e50:near
public CTaskSimpleCarOpenDoorFromOutside__ctor
public loc_645eb4
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenDoorFromOutside__ctor:
push -1
push offset _eh_handler_645e50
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
mov dword ptr [esi], offset __vt__CTaskSimpleCarOpenDoorFromOutside
mov byte ptr [esi + 8], dl
mov dword ptr [esi + 0Ch], edx
mov dword ptr [eax], ecx
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], dl
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 020h], edx
je short loc_645eb4
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_645eb4:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
