.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation10germanGameE:byte
public _ZN13CLocalisation16ScreamsFromKillsEv
.text segment byte public use32 'CODE'
_ZN13CLocalisation16ScreamsFromKillsEv:
mov al, byte ptr ds:[_ZN13CLocalisation10germanGameE]
test al, al
sete al
ret
db 090h,090h,090h,090h,090h
.text ends
end
