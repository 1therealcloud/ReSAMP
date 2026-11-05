.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FrontEndMenuManager:byte
extern _ZN12CMenuManagerC2Ev:near
extern _atexit:near
extern unknown_libname_178:near
public sub_84ee40
.text segment byte public use32 'CODE'
sub_84ee40:
mov ecx, offset FrontEndMenuManager
call near ptr _ZN12CMenuManagerC2Ev
push offset unknown_libname_178
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
