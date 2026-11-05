.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_86DF98:byte
public CTask_86DF98__constructor
.text segment byte public use32 'CODE'
CTask_86DF98__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_86DF98
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 014h], al
mov byte ptr [esi + 015h], al
mov eax, esi
pop esi
ret
.text ends
end
