.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexDie:byte
public CTaskComplexDie__ctor
.text segment byte public use32 'CODE'
CTaskComplexDie__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 014h], edx
xor edx, edx
mov dl, byte ptr [esp + 028h]
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 018h]
xor eax, eax
mov al, byte ptr [esp + 020h]
mov dword ptr [esi + 01Ch], ecx
xor ecx, ecx
mov cl, byte ptr [esp + 01Ch]
and edx, 1
shl edx, 1
mov dword ptr [esi], offset __vt__CTaskComplexDie
and eax, 1
or edx, eax
mov eax, dword ptr [esi + 020h]
shl edx, 1
and ecx, 1
or edx, ecx
mov ecx, dword ptr [esp + 024h]
and eax, 0FFFFFFF8h
or edx, eax
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 024h], ecx
mov eax, esi
pop esi
ret 024h
db 090h,090h,090h,090h
.text ends
end
