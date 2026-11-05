.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86FB18:byte
extern _eh_handler_6611b0:near
public CTask_86FB18__constructor
public loc_661205
.text segment byte public use32 'CODE'
CTask_86FB18__constructor:
push -1
push offset _eh_handler_6611b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov bl, byte ptr [esp + 020h]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi], offset __vt__CTask_86FB18
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 024h], edx
mov byte ptr [esi + 028h], dl
mov byte ptr [esi + 029h], dl
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], edx
mov dword ptr [eax], ecx
mov byte ptr [esi + 010h], bl
je short loc_661205
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_661205:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
