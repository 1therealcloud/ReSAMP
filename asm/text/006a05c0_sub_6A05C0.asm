.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A05C0
.text segment byte public use32 'CODE'
_sub_6A05C0:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 010h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ecx], eax
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
