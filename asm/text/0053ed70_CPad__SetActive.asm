.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
public CPad__SetActive
.text segment byte public use32 'CODE'
CPad__SetActive:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
