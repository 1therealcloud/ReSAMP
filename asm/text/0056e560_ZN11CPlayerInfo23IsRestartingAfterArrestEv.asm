.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CPlayerInfo23IsRestartingAfterArrestEv
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo23IsRestartingAfterArrestEv:
cmp byte ptr [ecx + 0DCh], 2
sete al
ret
db 090h,090h,090h,090h,090h
.text ends
end
