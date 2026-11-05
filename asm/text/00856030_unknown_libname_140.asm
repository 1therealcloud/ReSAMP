.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTempColModels15ms_colModelBBoxE:byte
extern _ZN9CColModelD2Ev:near
public unknown_libname_140
.text segment byte public use32 'CODE'
unknown_libname_140:
mov ecx, offset _ZN14CTempColModels15ms_colModelBBoxE
jmp near ptr _ZN9CColModelD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
