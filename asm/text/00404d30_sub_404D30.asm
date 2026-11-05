.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CIplStore8ms_pPoolE:byte
public _sub_404D30
public loc_404d52
.text segment byte public use32 'CODE'
_sub_404D30:
mov ecx, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_404d52
mov cl, byte ptr [esp + 8]
xor eax, eax
test cl, cl
sete cl
mov byte ptr [eax + 02Fh], cl
ret
loc_404d52:
mov edx, dword ptr [ecx]
imul eax, eax, 034h
mov cl, byte ptr [esp + 8]
add eax, edx
test cl, cl
sete cl
mov byte ptr [eax + 02Fh], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
