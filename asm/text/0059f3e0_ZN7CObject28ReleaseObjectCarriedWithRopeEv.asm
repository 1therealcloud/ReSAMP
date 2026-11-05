.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes6aRopesE:byte
extern _ZN6CRopes8FindRopeEj:near
extern sub_556030:near
public _ZN7CObject28ReleaseObjectCarriedWithRopeEv
.text segment byte public use32 'CODE'
_ZN7CObject28ReleaseObjectCarriedWithRopeEv:
push ecx
call near ptr _ZN6CRopes8FindRopeEj
mov ecx, eax
imul ecx, ecx, 0328h
add esp, 4
add ecx, offset _ZN6CRopes6aRopesE
jmp near ptr sub_556030
db 090h,090h,090h,090h
.text ends
end
