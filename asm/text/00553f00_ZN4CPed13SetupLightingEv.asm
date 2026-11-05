.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19ActivateDirectionalv:near
extern sub_553e40:near
public _ZN4CPed13SetupLightingEv
.text segment byte public use32 'CODE'
_ZN4CPed13SetupLightingEv:
push esi
mov esi, ecx
call near ptr _Z19ActivateDirectionalv
push esi
call near ptr sub_553e40
add esp, 4
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
