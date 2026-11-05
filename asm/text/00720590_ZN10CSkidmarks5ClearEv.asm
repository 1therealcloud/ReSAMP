.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c79bff:byte
extern unk_c7c6ff:byte
public _ZN10CSkidmarks5ClearEv
public loc_7205a0
.text segment byte public use32 'CODE'
_ZN10CSkidmarks5ClearEv:
mov eax, offset unk_c79bff
xor cl, cl
jmp short loc_7205a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7205a0:
mov byte ptr [eax - 1], cl
mov byte ptr [eax], cl
add eax, 0158h
cmp eax, offset unk_c7c6ff
jl short loc_7205a0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
