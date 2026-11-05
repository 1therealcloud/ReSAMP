.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D3830
.text segment byte public use32 'CODE'
_sub_4D3830:
mov dl, byte ptr [ecx + 0Ah]
xor eax, eax
test dl, dl
sete al
ret
db 090h,090h,090h,090h,090h
.text ends
end
