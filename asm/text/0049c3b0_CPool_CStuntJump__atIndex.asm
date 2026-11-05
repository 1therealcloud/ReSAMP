.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CStuntJump__atIndex
public loc_49c3c2
.text segment byte public use32 'CODE'
_CPool_CStuntJump__atIndex:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_49c3c2
xor eax, eax
ret 4
loc_49c3c2:
mov edx, dword ptr [ecx]
imul eax, eax, 044h
add eax, edx
ret 4
db 090h,090h,090h,090h
.text ends
end
