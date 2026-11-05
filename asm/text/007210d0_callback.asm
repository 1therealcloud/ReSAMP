.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c7c620:byte
public callback
.text segment byte public use32 'CODE'
callback:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
mov edx, dword ptr [ecx + 020h]
mov eax, dword ptr [edx]
mov ecx, dword ptr ds:[unk_c7c620]
mov dword ptr [eax + 4], ecx
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
