.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_86FB5C:byte
public CTask_86FB5C__constructor
.text segment byte public use32 'CODE'
CTask_86FB5C__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov al, byte ptr [esp + 8]
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi], offset __vt__CTask_86FB5C
mov byte ptr [esi + 0Dh], 0
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
