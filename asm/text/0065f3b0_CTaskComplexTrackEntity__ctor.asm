.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexTrackEntity:byte
extern _eh_handler_65f3b0:near
public CTaskComplexTrackEntity__ctor
.text segment byte public use32 'CODE'
CTaskComplexTrackEntity__ctor:
push -1
push offset _eh_handler_65f3b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edi, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
xor eax, eax
mov dword ptr [esi], offset __vt__CTaskComplexTrackEntity
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov byte ptr [esi + 038h], al
mov byte ptr [esi + 039h], al
lea edx, [esi + 010h]
mov dword ptr [edx], edi
mov edi, dword ptr [esp + 024h]
mov dword ptr [edx + 4], edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [edx + 8], edi
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [esi + 01Ch], dl
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 020h], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [esi + 024h], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [esp + 014h], eax
lea eax, [esi + 0Ch]
mov dword ptr [esi + 028h], edx
mov dl, byte ptr [esp + 03Ch]
push eax
mov dword ptr [eax], ecx
mov byte ptr [esi + 02Ch], dl
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 03Ch], 0BF800000h
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 024h
.text ends
end
