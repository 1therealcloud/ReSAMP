.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86fd18:byte
public _sub_667950
.text segment byte public use32 'CODE'
_sub_667950:
mov edx, dword ptr [esp + 4]
mov eax, ecx
push esi
mov dword ptr [eax], offset unk_86fd18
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
