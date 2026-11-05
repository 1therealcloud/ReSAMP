.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86FAF4:byte
extern _eh_handler_660f90:near
public CTask_86FAF4__constructor
public loc_661001
.text segment byte public use32 'CODE'
CTask_86FAF4__constructor:
push -1
push offset _eh_handler_660f90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
xor eax, eax
cmp edi, eax
mov dword ptr [esi], offset __vt__CTask_86FAF4
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 024h], al
mov byte ptr [esi + 025h], al
mov dword ptr [esi + 0Ch], ecx
mov cl, byte ptr [esp + 024h]
lea edx, [esi + 8]
mov dword ptr [esp + 014h], eax
mov dword ptr [edx], edi
mov byte ptr [esi + 010h], cl
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], 0FFFFFFFFh
mov byte ptr [esi + 028h], al
mov byte ptr [esi + 029h], al
mov byte ptr [esi + 02Ah], al
je short loc_661001
push edx
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_661001:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
