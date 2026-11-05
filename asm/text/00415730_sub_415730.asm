.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4156d0:near
public sub_415730
public loc_415794
public loc_4157c2
public loc_4157c4
public loc_4157dc
public loc_4157f8
public loc_415832
public loc_415860
public loc_415862
public loc_415896
public loc_4158d3
public loc_415902
public loc_415904
public loc_415923
public loc_415927
public loc_41592f
public loc_415943
.text segment byte public use32 'CODE'
sub_415730:
push ecx
mov eax, dword ptr [esp + 010h]
push ebx
push eax
call near ptr sub_4156d0
add esp, 4
sub eax, 0
je near ptr loc_415896
sub eax, 2
je near ptr loc_4157f8
sub eax, 2
jne near ptr loc_415927
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [edx]
mov byte ptr [esp + 4], 1
fsub dword ptr [ecx]
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx + 4]
fmulp st(1), st(0)
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [ecx + 0Ch]
fsub dword ptr [ecx]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_415794
mov byte ptr [esp + 4], 0
loc_415794:
fld dword ptr [edx]
fsub dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 01Ch]
fsub dword ptr [ecx + 010h]
fmulp st(1), st(0)
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 010h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 0Ch]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4157c2
mov bl, 1
jmp short loc_4157c4
loc_4157c2:
xor bl, bl
loc_4157c4:
fld dword ptr [edx]
fsub dword ptr [ecx + 018h]
fld dword ptr [ecx + 4]
fsub dword ptr [ecx + 01Ch]
fmulp st(1), st(0)
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 01Ch]
fld dword ptr [ecx]
fsub dword ptr [ecx + 018h]
loc_4157dc:
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_415923
mov al, 1
jmp near ptr loc_41592f
loc_4157f8:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [edx]
mov byte ptr [esp + 4], 1
fsub dword ptr [ecx]
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 8]
fmulp st(1), st(0)
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [ecx + 0Ch]
fsub dword ptr [ecx]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_415832
mov byte ptr [esp + 4], 0
loc_415832:
fld dword ptr [ecx + 020h]
fsub dword ptr [ecx + 014h]
fld dword ptr [edx]
fsub dword ptr [ecx + 0Ch]
fmulp st(1), st(0)
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 014h]
fld dword ptr [ecx + 018h]
fsub dword ptr [ecx + 0Ch]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_415860
mov bl, 1
jmp short loc_415862
loc_415860:
xor bl, bl
loc_415862:
fld dword ptr [edx]
fsub dword ptr [ecx + 018h]
fld dword ptr [ecx + 8]
fsub dword ptr [ecx + 020h]
fmulp st(1), st(0)
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 020h]
fld dword ptr [ecx]
fsub dword ptr [ecx + 018h]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_415923
mov al, 1
jmp near ptr loc_41592f
loc_415896:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [edx + 4]
mov byte ptr [esp + 4], 1
fsub dword ptr [ecx + 4]
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 8]
fmulp st(1), st(0)
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
je short loc_4158d3
mov byte ptr [esp + 4], 0
loc_4158d3:
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 010h]
fld dword ptr [ecx + 020h]
fsub dword ptr [ecx + 014h]
fmulp st(1), st(0)
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 014h]
fld dword ptr [ecx + 01Ch]
fsub dword ptr [ecx + 010h]
fmulp st(1), st(0)
fsubp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_415902
mov bl, 1
jmp short loc_415904
loc_415902:
xor bl, bl
loc_415904:
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 01Ch]
fld dword ptr [ecx + 8]
fsub dword ptr [ecx + 020h]
fmulp st(1), st(0)
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 020h]
fld dword ptr [ecx + 4]
fsub dword ptr [ecx + 01Ch]
jmp near ptr loc_4157dc
loc_415923:
xor al, al
jmp short loc_41592f
loc_415927:
mov al, byte ptr [esp + 6]
mov bl, byte ptr [esp + 5]
loc_41592f:
mov cl, byte ptr [esp + 4]
db 03Ah,0CBh ; cmp cl, bl
pop ebx
jne short loc_415943
db 03Ah,0C8h ; cmp cl, al
jne short loc_415943
mov eax, 1
pop ecx
ret
loc_415943:
xor eax, eax
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
