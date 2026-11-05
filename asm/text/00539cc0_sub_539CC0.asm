.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b71b68:byte
public _sub_539CC0
.text segment byte public use32 'CODE'
_sub_539CC0:
push edi
mov ecx, 0100h
xor eax, eax
mov edi, offset unk_b71b68
rep stosd
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
