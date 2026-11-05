.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones11m_CurrLevelE:byte
public _sub_407150
.text segment byte public use32 'CODE'
_sub_407150:
mov eax, dword ptr ds:[_ZN9CTheZones11m_CurrLevelE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
