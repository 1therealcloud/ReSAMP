.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectoryD2Ev:near
extern _playerImg:byte
public unknown_libname_184
.text segment byte public use32 'CODE'
unknown_libname_184:
mov ecx, offset _playerImg
jmp near ptr _ZN10CDirectoryD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
