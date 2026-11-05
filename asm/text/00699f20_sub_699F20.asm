.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_699F20
public loc_699f44
.text segment byte public use32 'CODE'
_sub_699F20:
mov eax, dword ptr [ecx]
cmp eax, 018h
jge short loc_699f44
lea eax, [eax + eax*2]
lea edx, [ecx + eax*4 + 4]
mov eax, dword ptr [esp + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 8], eax
inc dword ptr [ecx]
loc_699f44:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
