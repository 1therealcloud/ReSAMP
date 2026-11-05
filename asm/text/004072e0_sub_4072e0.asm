.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
public sub_4072e0
public loc_4072f2
.text segment byte public use32 'CODE'
sub_4072e0:
cmp word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], -1
jae short loc_4072f2
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
ret
loc_4072f2:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
ret
db 0FFh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
