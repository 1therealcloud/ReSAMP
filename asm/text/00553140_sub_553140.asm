.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_553140
.text segment byte public use32 'CODE'
_sub_553140:
mov dl, byte ptr [ecx + 035h]
xor eax, eax
test dl, dl
setg al
ret
db 090h,090h,090h,090h,090h
.text ends
end
