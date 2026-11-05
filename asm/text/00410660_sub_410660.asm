.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColStore11ms_pColPoolE:byte
public _sub_410660
public loc_41067f
.text segment byte public use32 'CODE'
_sub_410660:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_41067f
xor eax, eax
xor ecx, ecx
test eax, eax
setne cl
mov al, cl
ret
loc_41067f:
mov edx, dword ptr [ecx]
imul eax, eax, 02Ch
add eax, edx
xor ecx, ecx
test eax, eax
setne cl
mov al, cl
ret
.text ends
end
