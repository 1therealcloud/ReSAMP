.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTrain20bDisableRandomTrainsE:byte
public _ZN6CTrain19DisableRandomTrainsEb
.text segment byte public use32 'CODE'
_ZN6CTrain19DisableRandomTrainsEb:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN6CTrain20bDisableRandomTrainsE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
