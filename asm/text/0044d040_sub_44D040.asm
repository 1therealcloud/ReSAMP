.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_44D040
public loc_44d058
.text segment byte public use32 'CODE'
_sub_44D040:
mov eax, dword ptr [ecx]
cmp eax, 8
jge short loc_44d058
mov edx, dword ptr [esp + 4]
mov edx, dword ptr [edx]
mov dword ptr [ecx + eax*4 + 4], edx
inc dword ptr [ecx]
mov al, 1
ret 4
loc_44d058:
xor al, al
ret 4
db 090h,090h,090h
.text ends
end
