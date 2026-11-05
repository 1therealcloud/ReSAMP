.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86D994:byte
extern _eh_handler_621d10:near
public CTask_86D994__constructor
public loc_621d72
.text segment byte public use32 'CODE'
CTask_86D994__constructor:
push -1
push offset _eh_handler_621d10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
xor eax, eax
lea edx, [esi + 010h]
mov dword ptr [edx], ecx
mov dword ptr [esi], offset __vt__CTask_86D994
mov byte ptr [esi + 0Ch], al
mov byte ptr [esi + 0Dh], al
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov ecx, dword ptr [edx]
cmp ecx, eax
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], 0FFFFFFFFh
je short loc_621d72
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_621d72:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
