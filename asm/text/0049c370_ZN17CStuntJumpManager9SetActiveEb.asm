.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CStuntJumpManager9m_bActiveE:byte
public _ZN17CStuntJumpManager9SetActiveEb
.text segment byte public use32 'CODE'
_ZN17CStuntJumpManager9SetActiveEb:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN17CStuntJumpManager9m_bActiveE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
