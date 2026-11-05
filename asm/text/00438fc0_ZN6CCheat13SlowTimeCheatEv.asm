.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern unk_858b8c:byte
extern unk_858c84:byte
public _ZN6CCheat13SlowTimeCheatEv
public loc_438fe5
.text segment byte public use32 'CODE'
_ZN6CCheat13SlowTimeCheatEv:
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
test ah, 041h
jne short loc_438fe5
fld dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE]
loc_438fe5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
