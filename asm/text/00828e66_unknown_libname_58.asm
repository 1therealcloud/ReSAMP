.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3130:byte
public unknown_libname_58
public unknown_libname_59
.text segment byte public use32 'CODE'
unknown_libname_58:
fstp st(0)
unknown_libname_59:
fstp st(0)
fld tbyte ptr ds:[unk_8e3130]
cmp byte ptr [ebp - 090h], 0
db 07Fh,07h ; jg 0x828e80
.text ends
end
