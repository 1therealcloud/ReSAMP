.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9cBuoyancyD2Ev:near
extern mod_Buoyancy:byte
public unknown_libname_205
.text segment byte public use32 'CODE'
unknown_libname_205:
mov ecx, offset mod_Buoyancy
jmp near ptr _ZN9cBuoyancyD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
