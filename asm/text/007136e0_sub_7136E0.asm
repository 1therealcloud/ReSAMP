.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c6e388:byte
extern unk_c6e38c:byte
extern unk_c6e390:byte
public _sub_7136E0
.text segment byte public use32 'CODE'
_sub_7136E0:
mov edx, dword ptr ds:[unk_c6e388]
mov eax, dword ptr [esp + 4]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[unk_c6e38c]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr ds:[unk_c6e390]
mov dword ptr [ecx + 8], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
