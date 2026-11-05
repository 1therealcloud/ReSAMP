.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ControlsManager:byte
extern _ZN24CControllerConfigManagerC2Ev:near
public unknown_libname_130
.text segment byte public use32 'CODE'
unknown_libname_130:
mov ecx, offset ControlsManager
jmp near ptr _ZN24CControllerConfigManagerC2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
