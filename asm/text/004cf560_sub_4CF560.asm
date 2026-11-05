.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4CF560
public loc_4cf582
public loc_4cf58b
.text segment byte public use32 'CODE'
_sub_4CF560:
mov eax, dword ptr [ecx + 4]
mov cx, word ptr [eax + 4]
mov dl, cl
shr dl, 3
test dl, 1
je short loc_4cf58b
shr cl, 2
test cl, 1
je short loc_4cf582
mov cl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr cl, 1
ret
loc_4cf582:
mov dl, byte ptr [eax + 4]
mov eax, dword ptr [eax + 8]
shr dl, 1
ret
loc_4cf58b:
xor eax, eax
ret
db 090h,090h
.text ends
end
