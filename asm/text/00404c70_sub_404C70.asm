.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore8ms_pPoolE:byte
public _sub_404C70
public loc_404c86
.text segment byte public use32 'CODE'
_sub_404C70:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_404c86
xor eax, eax
ret
loc_404c86:
mov edx, dword ptr [ecx]
imul eax, eax, 034h
add eax, edx
ret
db 090h,090h
.text ends
end
