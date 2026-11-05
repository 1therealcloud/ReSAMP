.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CHeli19bPoliceHelisAllowedE:byte
public _ZN5CHeli17SwitchPoliceHelisEb
.text segment byte public use32 'CODE'
_ZN5CHeli17SwitchPoliceHelisEb:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN5CHeli19bPoliceHelisAllowedE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
