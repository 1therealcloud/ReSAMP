.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_870290:byte
public CTask_870290__constructor
.text segment byte public use32 'CODE'
CTask_870290__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [esp + 0Ch]
mov dword ptr [esi + 010h], eax
xor eax, eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi], offset __vt__CTask_870290
mov byte ptr [esi + 014h], cl
mov eax, esi
pop esi
ret 8
db 090h,090h,090h
.text ends
end
