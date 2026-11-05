.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CBrightLights13aBrightLightsE:byte
extern _ZN18CMotionBlurStreaks8aStreaksE:byte
public _sub_721D90
public loc_721da0
.text segment byte public use32 'CODE'
_sub_721D90:
mov eax, offset _ZN18CMotionBlurStreaks8aStreaksE
jmp short loc_721da0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_721da0:
mov dword ptr [eax], 0
add eax, 054h
cmp eax, offset _ZN13CBrightLights13aBrightLightsE
jl short loc_721da0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
