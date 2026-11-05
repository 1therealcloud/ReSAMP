.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN20CAERadioTrackManager22GetRadioStationNameKeyEaPc:near
extern _ZN5CText3GetEPKc:near
public _ZN20CAERadioTrackManager19GetRadioStationNameEa
public loc_4e9e3b
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager19GetRadioStationNameEa:
mov eax, dword ptr [esp + 4]
sub esp, 8
test al, al
jle short loc_4e9e3b
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
push eax
call near ptr _ZN20CAERadioTrackManager22GetRadioStationNameKeyEaPc
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
add esp, 8
ret 4
loc_4e9e3b:
xor eax, eax
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
