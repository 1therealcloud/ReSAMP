.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTaskSimpleDie:byte
public CTaskSimpleDie__ctor
.text segment byte public use32 'CODE'
CTaskSimpleDie__ctor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 01Ch], ecx
mov cl, byte ptr [esi + 020h]
mov dword ptr [esi + 8], eax
xor eax, eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
and cl, 0FCh
mov dword ptr [esi + 024h], eax
mov dword ptr [esi], offset __vt__CTaskSimpleDie
mov dword ptr [esi + 018h], edx
mov byte ptr [esi + 020h], cl
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
