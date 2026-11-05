.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern unk_858b90:byte
public _ZN6CCheat13FastTimeCheatEv
public loc_438fb1
.text segment byte public use32 'CODE'
_ZN6CCheat13FastTimeCheatEv:
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 5
jp short loc_438fb1
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
loc_438fb1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
