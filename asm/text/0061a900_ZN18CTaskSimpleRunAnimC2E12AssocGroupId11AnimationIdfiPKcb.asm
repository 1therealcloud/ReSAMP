.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV18CTaskSimpleRunAnim:byte
public _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 01Ch]
mov cl, byte ptr [esi + 0Ch]
mov edx, dword ptr [esp + 8]
and al, 1
shl al, 2
and cl, 0F8h
or al, cl
mov ecx, dword ptr [esp + 010h]
mov byte ptr [esi + 0Ch], al
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 010h], edx
mov dx, word ptr [esp + 014h]
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 8], 0
mov dword ptr [esi], offset _ZTV18CTaskSimpleRunAnim
mov dword ptr [esi + 018h], ecx
mov word ptr [esi + 01Ch], dx
mov eax, esi
pop esi
ret 018h
db 090h,090h,090h
.text ends
end
