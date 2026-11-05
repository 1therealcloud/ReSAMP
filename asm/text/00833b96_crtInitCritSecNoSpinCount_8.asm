.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__InitializeCriticalSection@4:byte
public ___crtInitCritSecNoSpinCount@8
.text segment byte public use32 'CODE'
___crtInitCritSecNoSpinCount@8:
push dword ptr [esp + 4]
call dword ptr ds:[__imp__InitializeCriticalSection@4]
xor eax, eax
inc eax
ret 8
.text ends
end
