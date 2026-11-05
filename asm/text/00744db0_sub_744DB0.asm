.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CLoadingScreen9m_bActiveE:byte
public _sub_744DB0
.text segment byte public use32 'CODE'
_sub_744DB0:
mov al, byte ptr ds:[_ZN14CLoadingScreen9m_bActiveE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
