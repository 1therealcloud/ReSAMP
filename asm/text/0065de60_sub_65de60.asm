.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86f8f8:byte
public sub_65de60
.text segment byte public use32 'CODE'
sub_65de60:
mov edx, dword ptr [esp + 4]
mov eax, ecx
push esi
mov dword ptr [eax], offset unk_86f8f8
mov esi, dword ptr [edx]
lea ecx, [eax + 4]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
