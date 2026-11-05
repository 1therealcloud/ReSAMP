.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather4RainE:byte
extern unk_858cc4:byte
public CWeather__IsRaining
public loc_4abf69
.text segment byte public use32 'CODE'
CWeather__IsRaining:
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 1
jne short loc_4abf69
mov eax, 1
ret
loc_4abf69:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
