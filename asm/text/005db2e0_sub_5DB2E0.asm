.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPlantMgr10m_scanCodeE:byte
public _sub_5DB2E0
.text segment byte public use32 'CODE'
_sub_5DB2E0:
mov ax, word ptr ds:[_ZN9CPlantMgr10m_scanCodeE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
