.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntityC2Ev:near
extern _ZTV6CDummy:byte
public _ZN6CDummyC2Ev
.text segment byte public use32 'CODE'
_ZN6CDummyC2Ev:
push esi
mov esi, ecx
call near ptr _ZN7CEntityC2Ev
mov al, byte ptr [esi + 036h]
and al, 0FDh
or al, 5
mov byte ptr [esi + 036h], al
mov dword ptr [esi], offset _ZTV6CDummy
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
