.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
public _sub_52D1A0
.text segment byte public use32 'CODE'
_sub_52D1A0:
mov al, byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE]
test al, al
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
