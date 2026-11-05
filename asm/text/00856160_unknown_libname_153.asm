.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPlayerInfoD2Ev:near
extern _ZN7CReplay10PlayerInfoE:byte
public unknown_libname_153
.text segment byte public use32 'CODE'
unknown_libname_153:
mov ecx, offset _ZN7CReplay10PlayerInfoE
jmp near ptr _ZN11CPlayerInfoD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
