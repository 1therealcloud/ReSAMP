.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV15CTaskSimpleAnim:byte
public _ZN15CTaskSimpleAnimC2Eb
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleAnimC2Eb:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 8]
mov cl, byte ptr [esi + 0Ch]
and al, 1
shl al, 2
and cl, 0F8h
or al, cl
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi], offset _ZTV15CTaskSimpleAnim
mov dword ptr [esi + 8], 0
mov eax, esi
pop esi
ret 4
db 090h
.text ends
end
