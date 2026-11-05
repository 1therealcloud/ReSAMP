.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern __vt__CTask_86D7FC:byte
public CTask_86D7FC__constructor
.text segment byte public use32 'CODE'
CTask_86D7FC__constructor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
xor eax, eax
mov byte ptr [esi + 8], al
mov dword ptr [esi + 014h], eax
mov dword ptr [esi], offset __vt__CTask_86D7FC
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], edx
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
