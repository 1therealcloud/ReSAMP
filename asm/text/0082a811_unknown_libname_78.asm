.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3160:byte
public unknown_libname_78
.text segment byte public use32 'CODE'
unknown_libname_78:
fstp st(0)
fld tbyte ptr ds:[unk_8e3160]
mov byte ptr [ebp - 090h], 3
ret
.text ends
end
