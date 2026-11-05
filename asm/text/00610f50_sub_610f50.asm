.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_610f50
public loc_611096
public loc_6110a0
public loc_6110aa
public loc_6110ad
public loc_6110b7
.text segment byte public use32 'CODE'
sub_610f50:
mov eax, dword ptr [esp + 4]
test eax, eax
je near ptr loc_6110b7
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je near ptr loc_6110b7
cmp eax, 1
je near ptr loc_6110b7
cmp ecx, 1
je near ptr loc_6110b7
cmp eax, 2
je near ptr loc_6110b7
cmp ecx, 2
je near ptr loc_6110b7
cmp eax, 3
je near ptr loc_6110b7
cmp ecx, 3
je near ptr loc_6110b7
cmp eax, 01Ah
je near ptr loc_6110b7
cmp ecx, 01Ah
je near ptr loc_6110b7
cmp eax, 01Bh
je near ptr loc_6110b7
cmp ecx, 01Bh
je near ptr loc_6110b7
cmp eax, 01Ch
je near ptr loc_6110b7
cmp ecx, 01Ch
je near ptr loc_6110b7
cmp eax, 01Dh
je near ptr loc_6110b7
cmp ecx, 01Dh
je near ptr loc_6110b7
cmp eax, 01Eh
je near ptr loc_6110b7
cmp ecx, 01Eh
je near ptr loc_6110b7
cmp eax, 01Fh
je near ptr loc_6110b7
cmp ecx, 01Fh
je near ptr loc_6110b7
cmp eax, 020h
je near ptr loc_6110b7
cmp ecx, 020h
je near ptr loc_6110b7
cmp eax, 021h
je near ptr loc_6110b7
cmp ecx, 021h
je near ptr loc_6110b7
cmp eax, 022h
je near ptr loc_6110b7
cmp ecx, 022h
je short loc_6110b7
cmp eax, 023h
je short loc_6110b7
cmp ecx, 023h
je short loc_6110b7
cmp eax, 024h
je short loc_6110b7
cmp ecx, 024h
je short loc_6110b7
cmp eax, 025h
je short loc_6110b7
cmp ecx, 025h
je short loc_6110b7
cmp eax, 026h
je short loc_6110b7
cmp ecx, 026h
je short loc_6110b7
cmp eax, 027h
je short loc_6110b7
cmp ecx, 027h
je short loc_6110b7
cmp eax, 028h
je short loc_6110b7
cmp ecx, 028h
je short loc_6110b7
cmp eax, 029h
je short loc_6110b7
cmp ecx, 029h
je short loc_6110b7
cmp eax, 02Ah
je short loc_6110b7
cmp ecx, 02Ah
je short loc_6110b7
cmp eax, 4
jl short loc_611096
cmp eax, 0Ah
jle short loc_6110b7
loc_611096:
cmp ecx, 4
jl short loc_6110a0
cmp ecx, 0Ah
jle short loc_6110b7
loc_6110a0:
cmp eax, 012h
je short loc_6110ad
cmp eax, 018h
je short loc_6110ad
loc_6110aa:
mov al, 1
ret
loc_6110ad:
cmp ecx, 012h
je short loc_6110aa
cmp ecx, 018h
je short loc_6110aa
loc_6110b7:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
