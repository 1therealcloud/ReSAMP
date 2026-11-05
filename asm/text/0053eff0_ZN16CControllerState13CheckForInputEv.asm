.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CControllerState13CheckForInputEv
public loc_53f086
.text segment byte public use32 'CODE'
_ZN16CControllerState13CheckForInputEv:
cmp word ptr [ecx + 4], 0
jne near ptr loc_53f086
cmp word ptr [ecx + 6], 0
jne near ptr loc_53f086
cmp word ptr [ecx], 0
jne short loc_53f086
cmp word ptr [ecx + 2], 0
jne short loc_53f086
cmp word ptr [ecx + 010h], 0
jne short loc_53f086
cmp word ptr [ecx + 012h], 0
jne short loc_53f086
cmp word ptr [ecx + 014h], 0
jne short loc_53f086
cmp word ptr [ecx + 016h], 0
jne short loc_53f086
cmp word ptr [ecx + 01Eh], 0
jne short loc_53f086
cmp word ptr [ecx + 020h], 0
jne short loc_53f086
cmp word ptr [ecx + 022h], 0
jne short loc_53f086
cmp word ptr [ecx + 01Ch], 0
jne short loc_53f086
cmp word ptr [ecx + 018h], 0
jne short loc_53f086
cmp word ptr [ecx + 01Ah], 0
jne short loc_53f086
cmp word ptr [ecx + 8], 0
jne short loc_53f086
cmp word ptr [ecx + 0Ah], 0
jne short loc_53f086
cmp word ptr [ecx + 0Ch], 0
jne short loc_53f086
cmp word ptr [ecx + 0Eh], 0
jne short loc_53f086
cmp word ptr [ecx + 024h], 0
jne short loc_53f086
cmp word ptr [ecx + 026h], 0
jne short loc_53f086
xor al, al
ret
loc_53f086:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
