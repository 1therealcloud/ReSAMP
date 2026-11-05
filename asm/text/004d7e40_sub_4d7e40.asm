.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern dummy_50AE10:near
extern fOne:byte
extern fZero:byte
extern unk_858c54:byte
extern unk_85a318:byte
extern unk_85f06c:byte
extern unk_85f070:byte
extern unk_85f074:byte
public sub_4d7e40
public loc_4d7ea6
public loc_4d7ebf
public loc_4d7ec6
public loc_4d7eea
public loc_4d7ef7
public loc_4d7f0e
.text segment byte public use32 'CODE'
sub_4d7e40:
fld dword ptr [esp + 8]
mov ecx, offset TheCamera
fsub dword ptr [esp + 4]
fstp dword ptr [esp + 8]
call near ptr dummy_50AE10
test al, al
jne short loc_4d7ebf
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4d7ebf
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_4d7ebf
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
cmp eax, ecx
jbe short loc_4d7ebf
fld dword ptr [esp + 8]
sub eax, ecx
test eax, eax
fmul qword ptr ds:[unk_85a318]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
jge short loc_4d7ea6
fadd dword ptr ds:[unk_858c54]
loc_4d7ea6:
fdivp st(1), st(0)
fmul dword ptr [esp + 014h]
fld st(0)
fabs
fcomp dword ptr ds:[unk_85f074]
fnstsw ax
test ah, 1
jne short loc_4d7ec6
fstp st(0)
loc_4d7ebf:
fld dword ptr ds:[fOne]
ret
loc_4d7ec6:
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4d7ef7
fld dword ptr ds:[unk_85f070]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_4d7eea
fstp st(0)
fld dword ptr ds:[unk_85f070]
loc_4d7eea:
fadd dword ptr ds:[unk_85f074]
fdivr dword ptr ds:[unk_85f074]
ret
loc_4d7ef7:
fld dword ptr ds:[unk_85f06c]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_4d7f0e
fstp st(0)
fld dword ptr ds:[unk_85f06c]
loc_4d7f0e:
fadd dword ptr ds:[unk_85f074]
fdivr dword ptr ds:[unk_85f074]
ret
db 090h,090h,090h,090h,090h
.text ends
end
