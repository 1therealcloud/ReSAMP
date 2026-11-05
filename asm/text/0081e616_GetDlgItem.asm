.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetDlgItem@8:byte
public GetDlgItem
.text segment byte public use32 'CODE'
GetDlgItem:
jmp dword ptr ds:[__imp__GetDlgItem@8]
.text ends
end
