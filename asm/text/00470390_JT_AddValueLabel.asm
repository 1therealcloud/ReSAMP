.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _jumptableLabelCount:byte
extern _jumptableLabels:byte
extern unk_a43cfc:byte
public _JT_AddValueLabel
.text segment byte public use32 'CODE'
_JT_AddValueLabel:
mov cx, word ptr ds:[_jumptableLabelCount]
mov edx, dword ptr [esp + 4]
movzx eax, cx
shl eax, 3
mov dword ptr [eax + _jumptableLabels], edx
mov edx, dword ptr [esp + 8]
inc cx
mov dword ptr [eax + unk_a43cfc], edx
mov word ptr ds:[_jumptableLabelCount], cx
ret
db 090h,090h,090h,090h,090h
.text ends
end
