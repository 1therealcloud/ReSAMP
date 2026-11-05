.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
public _sub_441200
.text segment byte public use32 'CODE'
_sub_441200:
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], 0
ret
db 090h,090h,090h,090h,090h
.text ends
end
