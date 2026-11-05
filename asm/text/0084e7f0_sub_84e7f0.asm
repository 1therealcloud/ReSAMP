.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather14NewWeatherTypeE:byte
extern unk_b7cb24:byte
public sub_84e7f0
.text segment byte public use32 'CODE'
sub_84e7f0:
mov ax, word ptr ds:[_ZN8CWeather14NewWeatherTypeE]
mov word ptr ds:[unk_b7cb24], ax
ret
db 090h,090h,090h
.text ends
end
