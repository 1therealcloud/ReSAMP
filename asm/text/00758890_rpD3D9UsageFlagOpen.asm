.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926e4:byte
public __rpD3D9UsageFlagOpen
.text segment byte public use32 'CODE'
__rpD3D9UsageFlagOpen:
mov eax, dword ptr ds:[unk_c926e4]
inc eax
mov dword ptr ds:[unk_c926e4], eax
mov eax, dword ptr [esp + 4]
ret
.text ends
end
