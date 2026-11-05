.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?__CxxUnhandledExceptionFilter@@YGJPAU_EXCEPTION_POINTERS@@@Z:near
extern __imp__SetUnhandledExceptionFilter@4:byte
extern unk_c9ac74:byte
public ?__CxxSetUnhandledExceptionFilter@@YAHXZ
.text segment byte public use32 'CODE'
?__CxxSetUnhandledExceptionFilter@@YAHXZ:
push offset ?__CxxUnhandledExceptionFilter@@YGJPAU_EXCEPTION_POINTERS@@@Z
call dword ptr ds:[__imp__SetUnhandledExceptionFilter@4]
mov dword ptr ds:[unk_c9ac74], eax
xor eax, eax
ret
.text ends
end
