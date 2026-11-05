.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN25CAEWaterCannonAudioEntity16UpdateParametersEP8CAESounds
public loc_502f07
public loc_502f11
public loc_502f17
.text segment byte public use32 'CODE'
_ZN25CAEWaterCannonAudioEntity16UpdateParametersEP8CAESounds:
cmp word ptr [esp + 8], -1
jne short loc_502f17
mov edx, dword ptr [esp + 4]
lea eax, [ecx + 090h]
mov ecx, 4
loc_502f07:
cmp dword ptr [eax], edx
jne short loc_502f11
mov dword ptr [eax], 0
loc_502f11:
add eax, 4
dec ecx
jne short loc_502f07
loc_502f17:
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
