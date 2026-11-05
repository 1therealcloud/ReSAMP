.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV23CTaskSimplePlayerOnFire:byte
public _ZN23CTaskSimplePlayerOnFireC2Ev
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFireC2Ev:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
xor eax, eax
mov dword ptr [esi], offset _ZTV23CTaskSimplePlayerOnFire
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 011h], al
mov byte ptr [esi + 014h], al
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
