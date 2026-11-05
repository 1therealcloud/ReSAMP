.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15ProcObjectMan_cC2Ev:near
extern _atexit:near
extern g_procObjMan:byte
extern unknown_libname_183:near
public sub_84fdc0
.text segment byte public use32 'CODE'
sub_84fdc0:
mov ecx, offset g_procObjMan
call near ptr _ZN15ProcObjectMan_cC2Ev
push offset unknown_libname_183
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
