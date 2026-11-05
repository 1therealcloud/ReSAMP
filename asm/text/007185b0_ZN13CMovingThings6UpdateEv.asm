.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEscalators6UpdateEv:near
extern _ZN12CPlaneTrails6UpdateEv:near
public _ZN13CMovingThings6UpdateEv
.text segment byte public use32 'CODE'
_ZN13CMovingThings6UpdateEv:
call near ptr _ZN12CPlaneTrails6UpdateEv
jmp near ptr _ZN11CEscalators6UpdateEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
