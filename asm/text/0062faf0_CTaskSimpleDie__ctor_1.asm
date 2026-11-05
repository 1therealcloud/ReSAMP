.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTaskSimpleDie:byte
public CTaskSimpleDie__ctor_1
.text segment byte public use32 'CODE'
CTaskSimpleDie__ctor_1:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 018h], ecx
mov cl, byte ptr [esi + 020h]
xor eax, eax
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 8], eax
and cl, 0FCh
mov dword ptr [esi + 024h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleDie
mov dword ptr [esi + 0Ch], 0Fh
mov dword ptr [esi + 01Ch], edx
mov byte ptr [esi + 020h], cl
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
