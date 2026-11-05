.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexDestroyCarArmed:byte
extern _eh_handler_621f50:near
public CTaskComplexDestroyCarArmed__ctor
public loc_621fdf
.text segment byte public use32 'CODE'
CTaskComplexDestroyCarArmed__ctor:
push -1
push offset _eh_handler_621f50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
xor eax, eax
cmp ecx, eax
mov dword ptr [esi], offset __vt__CTaskComplexDestroyCarArmed
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 058h], edx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 05Ch], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 04Ch], eax
mov byte ptr [esi + 050h], al
mov dword ptr [esi + 054h], 0FFFFFFFFh
mov dword ptr [esi + 060h], edx
je short loc_621fdf
lea eax, [esp + 018h]
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_621fdf:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
