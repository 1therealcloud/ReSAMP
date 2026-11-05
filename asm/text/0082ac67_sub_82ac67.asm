.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetUnhandledExceptionFilter@4:byte
extern unk_c9ac74:byte
public sub_82ac67
.text segment byte public use32 'CODE'
sub_82ac67:
push dword ptr ds:[unk_c9ac74]
call dword ptr ds:[__imp__SetUnhandledExceptionFilter@4]
ret
.text ends
end
