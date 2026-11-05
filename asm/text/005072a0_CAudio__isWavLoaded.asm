.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAudioManager__isWavLoaded:near
public CAudio__isWavLoaded
.text segment byte public use32 'CODE'
CAudio__isWavLoaded:
add ecx, 02A0h
jmp near ptr CAudioManager__isWavLoaded
db 090h,090h,090h,090h,090h
.text ends
end
