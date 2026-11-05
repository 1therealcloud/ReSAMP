.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CWeather4RainE:byte
extern unk_858cc4:byte
public CTaskComplexWaitForDryWeather__m20
public loc_632858
.text segment byte public use32 'CODE'
CTaskComplexWaitForDryWeather__m20:
fld dword ptr ds:[_ZN8CWeather4RainE]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 1
je short loc_632858
xor eax, eax
ret 4
loc_632858:
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 024h]
db 090h,090h,090h
.text ends
end
