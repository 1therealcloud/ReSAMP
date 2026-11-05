.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN11CHudColoursD2Ev:near
public unknown_libname_179
.text segment byte public use32 'CODE'
unknown_libname_179:
mov ecx, offset HudColour
jmp near ptr _ZN11CHudColoursD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
