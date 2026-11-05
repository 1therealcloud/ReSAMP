.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c14:byte
extern unk_858fc8:byte
public _ZN15CAEAudioUtility10AudioLog10Ef
public loc_4d9e6a
.text segment byte public use32 'CODE'
_ZN15CAEAudioUtility10AudioLog10Ef:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 1
jne short loc_4d9e6a
fldlg2
fld dword ptr [esp + 4]
fyl2x
ret
loc_4d9e6a:
fld dword ptr ds:[unk_858fc8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
