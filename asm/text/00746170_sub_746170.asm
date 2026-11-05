.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern subsystemInfo:byte
extern uiAdapter:byte
public _sub_746170
.text segment byte public use32 'CODE'
_sub_746170:
mov eax, dword ptr ds:[uiAdapter]
lea eax, [eax + eax*4]
shl eax, 4
add eax, offset subsystemInfo
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
