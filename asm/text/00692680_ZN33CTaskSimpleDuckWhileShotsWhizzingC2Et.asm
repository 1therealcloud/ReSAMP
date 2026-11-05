.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZTV15CTaskSimpleDuck:byte
extern _ZTV33CTaskSimpleDuckWhileShotsWhizzing:byte
public _ZN33CTaskSimpleDuckWhileShotsWhizzingC2Et
.text segment byte public use32 'CODE'
_ZN33CTaskSimpleDuckWhileShotsWhizzingC2Et:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov dx, word ptr [esp + 8]
xor eax, eax
mov dword ptr [esi], offset _ZTV15CTaskSimpleDuck
mov byte ptr [esi + 018h], al
mov byte ptr [esi + 019h], al
mov cl, 1
mov byte ptr [esi + 01Ah], cl
mov byte ptr [esi + 01Bh], cl
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 024h], al
mov byte ptr [esi + 025h], 0FFh
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 8], ecx
mov word ptr [esi + 0Ch], dx
mov word ptr [esi + 0Eh], 0FFFFh
mov dword ptr [esi], offset _ZTV33CTaskSimpleDuckWhileShotsWhizzing
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
