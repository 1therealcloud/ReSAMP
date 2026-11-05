.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CStuntJumpManager11m_iNumJumpsE:byte
public _sub_558DD0
.text segment byte public use32 'CODE'
_sub_558DD0:
mov eax, dword ptr ds:[_ZN17CStuntJumpManager11m_iNumJumpsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
