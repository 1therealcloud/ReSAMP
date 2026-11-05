.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw15ms_fAspectRatioE:byte
extern unk_8595f0:byte
extern unk_85f09c:byte
extern unk_862ce4:byte
extern unk_b6f065:byte
extern unk_ba6793:byte
public _ZN5CDraw20CalculateAspectRatioEv
public loc_6ff43b
public loc_6ff44c
.text segment byte public use32 'CODE'
_ZN5CDraw20CalculateAspectRatioEv:
mov al, byte ptr ds:[unk_ba6793]
test al, al
mov al, byte ptr ds:[unk_b6f065]
je short loc_6ff43b
fld dword ptr ds:[unk_862ce4]
fst dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
ret
loc_6ff43b:
test al, al
je short loc_6ff44c
fld dword ptr ds:[unk_8595f0]
fst dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
ret
loc_6ff44c:
fld dword ptr ds:[unk_85f09c]
fst dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
