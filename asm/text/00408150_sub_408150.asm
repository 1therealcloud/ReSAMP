.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _gta3ImgDescriptorNum:byte
public _sub_408150
.text segment byte public use32 'CODE'
_sub_408150:
mov eax, dword ptr ds:[_gta3ImgDescriptorNum]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
