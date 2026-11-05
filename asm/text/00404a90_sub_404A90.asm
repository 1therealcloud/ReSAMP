.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore8ms_pPoolE:byte
public _sub_404A90
public loc_404aad
.text segment byte public use32 'CODE'
_sub_404A90:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_404aad
mov cl, byte ptr [esp + 8]
xor eax, eax
mov byte ptr [eax + 02Ch], cl
ret
loc_404aad:
mov edx, dword ptr [ecx]
imul eax, eax, 034h
add eax, edx
mov dl, byte ptr [esp + 8]
mov byte ptr [eax + 02Ch], dl
ret
db 090h,090h,090h,090h
.text ends
end
