.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud18m_HelpMessageStateE:byte
public CHud__HelpMessageShown
.text segment byte public use32 'CODE'
CHud__HelpMessageShown:
mov eax, dword ptr ds:[_ZN4CHud18m_HelpMessageStateE]
test eax, eax
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
