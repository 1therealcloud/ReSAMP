.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b72f38:byte
extern unk_b731a8:byte
public CPad__isStandardKeyJustPressed
public loc_4d59d3
.text segment byte public use32 'CODE'
CPad__isStandardKeyJustPressed:
movzx eax, byte ptr [esp + 4]
shl eax, 1
cmp word ptr [eax + unk_b731a8], 0
je short loc_4d59d3
cmp word ptr [eax + unk_b72f38], 0
jne short loc_4d59d3
mov eax, 1
ret 4
loc_4d59d3:
xor eax, eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
