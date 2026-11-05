.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRopes8FindRopeEj:near
extern unk_b76bd0:byte
public _ZN7CObject24GetObjectCarriedWithRopeEv
.text segment byte public use32 'CODE'
_ZN7CObject24GetObjectCarriedWithRopeEv:
push ecx
call near ptr _ZN6CRopes8FindRopeEj
imul eax, eax, 0328h
mov eax, dword ptr [eax + unk_b76bd0]
add esp, 4
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
