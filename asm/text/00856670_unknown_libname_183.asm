.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15ProcObjectMan_cD2Ev:near
extern g_procObjMan:byte
public unknown_libname_183
.text segment byte public use32 'CODE'
unknown_libname_183:
mov ecx, offset g_procObjMan
jmp near ptr _ZN15ProcObjectMan_cD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
