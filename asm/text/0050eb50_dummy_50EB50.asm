.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN8CIdleCam15SetTargetPlayerEv:near
public dummy_50EB50
.text segment byte public use32 'CODE'
dummy_50EB50:
push esi
push -1
mov esi, ecx
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, esi
call near ptr _ZN8CIdleCam15SetTargetPlayerEv
mov byte ptr [esi + 078h], 1
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
