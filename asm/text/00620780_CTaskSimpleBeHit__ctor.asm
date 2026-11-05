.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskSimpleBeHit:byte
extern _eh_handler_620780:near
public CTaskSimpleBeHit__ctor
public loc_6207ea
.text segment byte public use32 'CODE'
CTaskSimpleBeHit__ctor:
push -1
push offset _eh_handler_620780
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov edi, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi + 018h], edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], edi
mov edi, dword ptr [esp + 024h]
lea eax, [esi + 8]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset __vt__CTaskSimpleBeHit
mov dword ptr [eax], ecx
mov byte ptr [esi + 0Ch], dl
mov byte ptr [esi + 0Dh], dl
mov dword ptr [esi + 010h], 0BFh
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 020h], edi
mov dword ptr [esi + 024h], edx
je short loc_6207ea
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6207ea:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h
.text ends
end
