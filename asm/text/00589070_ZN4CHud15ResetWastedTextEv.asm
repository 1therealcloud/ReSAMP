.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?StyledText_3:byte
extern _ZN4CHud12m_BigMessageE:byte
extern unk_baa3dc:byte
extern unk_baa3e4:byte
public _ZN4CHud15ResetWastedTextEv
.text segment byte public use32 'CODE'
_ZN4CHud15ResetWastedTextEv:
xor al, al
mov dword ptr ds:[unk_baa3e4], 0
mov byte ptr ds:[_?StyledText_3], al
mov dword ptr ds:[unk_baa3dc], 0
mov byte ptr ds:[_ZN4CHud12m_BigMessageE], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
