.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats24FavoriteRadioStationListE:byte
public _ZN6CStats31GetFullFavoriteRadioStationListEv
.text segment byte public use32 'CODE'
_ZN6CStats31GetFullFavoriteRadioStationListEv:
mov eax, offset _ZN6CStats24FavoriteRadioStationListE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
