.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectoryC2Ev:near
extern _atexit:near
extern _playerImg:byte
extern unknown_libname_184:near
public sub_84fe40
.text segment byte public use32 'CODE'
sub_84fe40:
mov ecx, offset _playerImg
call near ptr _ZN10CDirectoryC2Ev
push offset unknown_libname_184
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
