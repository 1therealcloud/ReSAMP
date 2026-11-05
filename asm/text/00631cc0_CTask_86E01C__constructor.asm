.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_86E01C:byte
public CTask_86E01C__constructor
.text segment byte public use32 'CODE'
CTask_86E01C__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
xor eax, eax
mov byte ptr [esi + 8], al
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTask_86E01C
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
