.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_86E1DC:byte
public CTask_86E1DC__constructor
.text segment byte public use32 'CODE'
CTask_86E1DC__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
xor eax, eax
mov dword ptr [esi], offset __vt__CTask_86E1DC
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 011h], al
mov eax, esi
pop esi
ret
.text ends
end
