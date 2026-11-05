.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay4ModeE:byte
public _sub_4073E0
.text segment byte public use32 'CODE'
_sub_4073E0:
mov cl, byte ptr ds:[_ZN7CReplay4ModeE]
xor eax, eax
cmp cl, 1
sete al
ret
db 090h
.text ends
end
