.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_60:near
public unknown_libname_49
.text segment byte public use32 'CODE'
unknown_libname_49:
call near ptr unknown_libname_60
db 0EBh,0F6h ; jmp 0x828dba
.text ends
end
