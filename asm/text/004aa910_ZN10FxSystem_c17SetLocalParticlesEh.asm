.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10FxSystem_c17SetLocalParticlesEh
.text segment byte public use32 'CODE'
_ZN10FxSystem_c17SetLocalParticlesEh:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 062h]
shl al, 1
xor al, dl
and al, 2
xor dl, al
mov byte ptr [ecx + 062h], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
