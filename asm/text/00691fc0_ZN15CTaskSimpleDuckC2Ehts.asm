.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZTV15CTaskSimpleDuck:byte
public _ZN15CTaskSimpleDuckC2Ehts
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuckC2Ehts:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
xor eax, eax
mov cl, 1
mov byte ptr [esi + 01Ah], cl
mov byte ptr [esi + 01Bh], cl
mov cl, byte ptr [esp + 8]
mov byte ptr [esi + 018h], al
mov byte ptr [esi + 019h], al
mov dword ptr [esi], offset _ZTV15CTaskSimpleDuck
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 024h], cl
mov cx, word ptr [esp + 0Ch]
mov byte ptr [esi + 025h], 0FFh
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 8], edx
mov dx, word ptr [esp + 010h]
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov word ptr [esi + 0Ch], cx
mov word ptr [esi + 0Eh], dx
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
