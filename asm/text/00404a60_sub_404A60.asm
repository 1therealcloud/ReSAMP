.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore8ms_pPoolE:byte
public _sub_404A60
public loc_404a7b
.text segment byte public use32 'CODE'
_sub_404A60:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_404a7b
xor eax, eax
mov eax, 010h
ret
loc_404a7b:
mov edx, dword ptr [ecx]
imul eax, eax, 034h
add eax, edx
add eax, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
