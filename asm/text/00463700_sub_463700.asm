.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager12ms_bDisabledE:byte
public _sub_463700
.text segment byte public use32 'CODE'
_sub_463700:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN17CEntryExitManager12ms_bDisabledE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
