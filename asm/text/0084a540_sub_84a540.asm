.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerInfoC2Ev:near
extern _ZN7CReplay10PlayerInfoE:byte
extern _atexit:near
extern unknown_libname_153:near
public sub_84a540
.text segment byte public use32 'CODE'
sub_84a540:
mov ecx, offset _ZN7CReplay10PlayerInfoE
call near ptr _ZN11CPlayerInfoC2Ev
push offset unknown_libname_153
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
