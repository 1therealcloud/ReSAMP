.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E9A40
public loc_5e9a48
.text segment byte public use32 'CODE'
_sub_5E9A40:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_5e9a48
ret
loc_5e9a48:
mov ecx, dword ptr [ecx + 0Ch]
sub ecx, eax
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, edx
ret
.text ends
end
