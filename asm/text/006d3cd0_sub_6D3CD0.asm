.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes6aRopesE:byte
extern _ZN6CRopes8FindRopeEj:near
extern sub_5569c0:near
public _sub_6D3CD0
.text segment byte public use32 'CODE'
_sub_6D3CD0:
add ecx, 01Dh
push ecx
call near ptr _ZN6CRopes8FindRopeEj
mov ecx, eax
imul ecx, ecx, 0328h
add esp, 4
add ecx, offset _ZN6CRopes6aRopesE
jmp near ptr sub_5569c0
db 090h
.text ends
end
