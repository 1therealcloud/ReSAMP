.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_664AC0
.text segment byte public use32 'CODE'
_sub_664AC0:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
add ecx, 4
push esi
mov esi, dword ptr [ecx]
lea edx, [eax + 4]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
