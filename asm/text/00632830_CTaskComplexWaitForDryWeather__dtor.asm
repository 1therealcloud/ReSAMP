.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern __vt__CTaskComplexWaitForDryWeather:byte
public CTaskComplexWaitForDryWeather__dtor
.text segment byte public use32 'CODE'
CTaskComplexWaitForDryWeather__dtor:
mov dword ptr [ecx], offset __vt__CTaskComplexWaitForDryWeather
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
