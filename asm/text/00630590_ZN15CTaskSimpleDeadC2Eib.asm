.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV15CTaskSimpleDead:byte
public _ZN15CTaskSimpleDeadC2Eib
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDeadC2Eib:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esp + 0Ch]
mov dl, byte ptr [esi + 0Ch]
mov eax, dword ptr [esp + 8]
and cl, 1
shl cl, 1
and dl, 0F9h
or cl, dl
mov dword ptr [esi + 8], eax
or cl, 1
mov dword ptr [esi], offset _ZTV15CTaskSimpleDead
mov byte ptr [esi + 0Ch], cl
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
