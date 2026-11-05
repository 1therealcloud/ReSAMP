.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexScreamInCarThenLeave:byte
extern _eh_handler_63c240:near
public CTaskComplexScreamInCarThenLeave__ctor
public loc_63c297
.text segment byte public use32 'CODE'
CTaskComplexScreamInCarThenLeave__ctor:
push -1
push offset _eh_handler_63c240
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
lea eax, [esi + 0Ch]
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi], offset __vt__CTaskComplexScreamInCarThenLeave
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], edx
mov byte ptr [esi + 01Ch], dl
mov byte ptr [esi + 01Dh], dl
mov ecx, dword ptr [eax]
cmp ecx, edx
mov dword ptr [esp + 010h], edx
je short loc_63c297
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63c297:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
