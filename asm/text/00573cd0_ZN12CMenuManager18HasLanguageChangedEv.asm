.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CMenuManager18HasLanguageChangedEv
public loc_573ce7
.text segment byte public use32 'CODE'
_ZN12CMenuManager18HasLanguageChangedEv:
mov al, byte ptr [ecx + 084h]
cmp byte ptr [ecx + 085h], al
je short loc_573ce7
mov byte ptr [ecx + 085h], al
mov al, 1
ret
loc_573ce7:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
