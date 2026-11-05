.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
public _sub_5B3650
.text segment byte public use32 'CODE'
_sub_5B3650:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
