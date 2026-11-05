.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CRenderer17m_loadingPriorityE:byte
public _sub_407370
.text segment byte public use32 'CODE'
_sub_407370:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN9CRenderer17m_loadingPriorityE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
