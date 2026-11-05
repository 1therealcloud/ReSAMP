.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ShowCursor@4:byte
public _psMouseSetVisibility
.text segment byte public use32 'CODE'
_psMouseSetVisibility:
mov eax, dword ptr [esp + 4]
push eax
call dword ptr ds:[__imp__ShowCursor@4]
ret
db 090h,090h,090h,090h
.text ends
end
