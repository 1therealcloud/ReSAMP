.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw12ms_fFarClipZE:byte
public _sub_509710
.text segment byte public use32 'CODE'
_sub_509710:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN5CDraw12ms_fFarClipZE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
