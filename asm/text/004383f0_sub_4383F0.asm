.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer13ms_fTimeScaleE:byte
public _sub_4383F0
.text segment byte public use32 'CODE'
_sub_4383F0:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
