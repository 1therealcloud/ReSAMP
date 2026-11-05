.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
public _sub_45B100
.text segment byte public use32 'CODE'
_sub_45B100:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
