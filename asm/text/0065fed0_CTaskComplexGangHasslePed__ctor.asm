.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexGangHasslePed:byte
extern _eh_handler_65fed0:near
public CTaskComplexGangHasslePed__ctor
public loc_65ff36
.text segment byte public use32 'CODE'
CTaskComplexGangHasslePed__ctor:
push -1
push offset _eh_handler_65fed0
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
cmp ecx, eax
mov dword ptr [esi], offset __vt__CTaskComplexGangHasslePed
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], eax
mov byte ptr [esi + 028h], al
mov byte ptr [esi + 029h], al
mov dword ptr [esi + 010h], edi
mov edi, dword ptr [esp + 024h]
mov dword ptr [esi + 014h], edi
mov edi, dword ptr [esp + 028h]
lea edx, [esi + 0Ch]
mov dword ptr [esp + 014h], eax
mov dword ptr [edx], ecx
mov dword ptr [esi + 018h], edi
mov byte ptr [esi + 01Ch], al
je short loc_65ff36
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65ff36:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h
.text ends
end
