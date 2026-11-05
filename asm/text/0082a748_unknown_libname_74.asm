.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3160:byte
public unknown_libname_74
public unknown_libname_75
.text segment byte public use32 'CODE'
unknown_libname_74:
fstp st(0)
unknown_libname_75:
fstp st(0)
fld tbyte ptr ds:[unk_8e3160]
mov byte ptr [ebp - 090h], 2
ret
.text ends
end
