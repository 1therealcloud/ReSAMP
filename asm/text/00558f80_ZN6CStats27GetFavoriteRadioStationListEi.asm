.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZN6CStats27GetFavoriteRadioStationListEi
.text segment byte public use32 'CODE'
_ZN6CStats27GetFavoriteRadioStationListEi:
fld dword ptr ds:[fZero]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
