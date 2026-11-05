.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_ShowCursor:byte
public _psMouseSetVisibility
.text segment byte public use32 'CODE'
_psMouseSetVisibility:
mov eax, dword ptr [esp + 4]
push eax
call dword ptr ds:[__imp_ShowCursor]
ret
db 090h,090h,090h,090h
.text ends
end
