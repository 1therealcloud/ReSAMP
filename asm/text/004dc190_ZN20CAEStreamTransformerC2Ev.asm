.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEStreamTransformer10InitialiseEv:near
public _ZN20CAEStreamTransformerC2Ev
.text segment byte public use32 'CODE'
_ZN20CAEStreamTransformerC2Ev:
push esi
mov esi, ecx
call near ptr _ZN20CAEStreamTransformer10InitialiseEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
