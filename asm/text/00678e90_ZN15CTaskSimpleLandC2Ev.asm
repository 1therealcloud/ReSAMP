.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV15CTaskSimpleLand:byte
public _ZN15CTaskSimpleLandC2Ev
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleLandC2Ev:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [esi + 010h]
mov dword ptr [esi + 0Ch], eax
cmp eax, -1
sete al
and al, 1
or al, 2
shl al, 1
and cl, 0FCh
or al, cl
mov byte ptr [esi + 010h], al
mov dword ptr [esi], offset _ZTV15CTaskSimpleLand
mov dword ptr [esi + 8], 0
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
