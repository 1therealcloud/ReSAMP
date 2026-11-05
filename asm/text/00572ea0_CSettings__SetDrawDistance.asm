.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CRenderer15ms_lodDistScaleE:byte
public CSettings__SetDrawDistance
.text segment byte public use32 'CODE'
CSettings__SetDrawDistance:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN9CRenderer15ms_lodDistScaleE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
