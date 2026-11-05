.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern fOne:byte
public _ZN6CTimer21GetIsSlowMotionActiveEv
public loc_561ae6
.text segment byte public use32 'CODE'
_ZN6CTimer21GetIsSlowMotionActiveEv:
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_561ae6
mov al, 1
ret
loc_561ae6:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
