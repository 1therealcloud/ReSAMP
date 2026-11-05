.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad12DuckJustDownEv
public loc_540734
public loc_540737
public loc_54074b
.text segment byte public use32 'CODE'
_ZN4CPad12DuckJustDownEv:
cmp word ptr [ecx + 010Eh], 0
jne short loc_540734
mov al, byte ptr [ecx + 011Ah]
test al, al
je short loc_540737
loc_540734:
xor al, al
ret
loc_540737:
cmp word ptr [ecx + 024h], 0
je short loc_54074b
cmp word ptr [ecx + 054h], 0
jne short loc_54074b
mov eax, 1
ret
loc_54074b:
xor eax, eax
ret
db 090h,090h
.text ends
end
