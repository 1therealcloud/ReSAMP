.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN11CHudColoursC2Ev:near
extern _atexit:near
extern unknown_libname_179:near
public sub_84f1f0
.text segment byte public use32 'CODE'
sub_84f1f0:
mov ecx, offset HudColour
call near ptr _ZN11CHudColoursC2Ev
push offset unknown_libname_179
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
