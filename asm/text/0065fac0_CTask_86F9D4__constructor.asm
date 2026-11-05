.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTask_86F9D4:byte
extern _eh_handler_65fac0:near
public CTask_86F9D4__constructor
public loc_65fb32
.text segment byte public use32 'CODE'
CTask_86F9D4__constructor:
push -1
push offset _eh_handler_65fac0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov cl, byte ptr [esp + 024h]
mov edi, dword ptr [esp + 01Ch]
xor eax, eax
cmp edi, eax
mov dword ptr [esi], offset __vt__CTask_86F9D4
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov byte ptr [esi + 040h], al
mov byte ptr [esi + 041h], al
mov byte ptr [esi + 018h], cl
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esp + 02Ch]
lea edx, [esi + 010h]
mov dword ptr [esp + 014h], eax
mov dword ptr [edx], edi
mov dword ptr [esi + 014h], 0FFFFFFFFh
mov dword ptr [esi + 020h], ecx
mov byte ptr [esi + 030h], al
mov dword ptr [esi + 034h], eax
je short loc_65fb32
push edx
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65fb32:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
