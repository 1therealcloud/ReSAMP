.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_86F4C8:byte
public CTask_86F4C8__constructor
.text segment byte public use32 'CODE'
CTask_86F4C8__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 8]
mov ecx, dword ptr [esp + 8]
and al, 0FDh
or al, 1
mov byte ptr [esi + 8], al
mov dword ptr [esi], offset __vt__CTask_86F4C8
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], 0
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
