.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_403C70
public loc_403c86
.text segment byte public use32 'CODE'
_sub_403C70:
cmp bh, 03Ch
je short loc_403c86
cmp bh, 03Dh
je short loc_403c86
cmp bh, 058h
je short loc_403c86
cmp bh, 059h
je short loc_403c86
clc
ret
loc_403c86:
stc
ret
.text ends
end
