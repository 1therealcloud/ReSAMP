.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation10frenchGameE:byte
extern _ZN13CLocalisation10germanGameE:byte
extern _ZN13CLocalisation9nastyGameE:byte
public _ZN13CLocalisation13SetNormalGameEv
.text segment byte public use32 'CODE'
_ZN13CLocalisation13SetNormalGameEv:
xor al, al
mov byte ptr ds:[_ZN13CLocalisation9nastyGameE], 1
mov byte ptr ds:[_ZN13CLocalisation10frenchGameE], al
mov byte ptr ds:[_ZN13CLocalisation10germanGameE], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
