.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __powhlp:near
extern aPow_0:byte
extern sub_822352:near
extern unk_8e3130:byte
extern unk_8e3160:byte
extern unk_c9abfc:byte
extern unknown_libname_62:near
extern unknown_libname_64:near
extern unknown_libname_65:near
extern unknown_libname_67:near
extern unknown_libname_69:near
extern unknown_libname_72:near
public sub_82218d
public loc_8221a1
public loc_8221cd
public loc_8221da
public loc_8221e8
public loc_822205
public loc_822224
public loc_822237
public loc_822240
public loc_822247
public loc_822250
public loc_822254
public loc_82226a
public loc_822288
public loc_8222c3
public loc_822309
public loc_822313
public loc_822324
public loc_82232d
.text segment byte public use32 'CODE'
sub_82218d:
mov ecx, eax
push eax
wait
fnstcw word ptr [esp]
cmp word ptr [esp], 027Fh
je short loc_8221a1
call near ptr unknown_libname_65
loc_8221a1:
and ecx, 07FF00000h
lea edx, [esp + 8]
cmp ecx, 07FF00000h
je near ptr loc_822254
call near ptr unknown_libname_67
je near ptr loc_822250
test eax, 07FF00000h
je near ptr loc_8222c3
loc_8221cd:
mov cl, byte ptr [esp + 0Fh]
and cl, 080h
jne near ptr loc_82232d
loc_8221da:
fyl2x
call near ptr unknown_libname_64
cmp cl, 1
jne short loc_8221e8
fchs
loc_8221e8:
cmp dword ptr ds:[unk_c9abfc], 0
jne near ptr unknown_libname_69
lea ecx, ds:[aPow_0]
mov edx, 01Dh
jmp near ptr unknown_libname_72
loc_822205:
cmp dword ptr ds:[unk_c9abfc], 0
jne near ptr unknown_libname_69
lea ecx, ds:[aPow_0]
mov edx, 01Dh
call near ptr unknown_libname_62
pop edx
ret
loc_822224:
lea edx, [esp + 8]
call near ptr unknown_libname_67
test byte ptr [esp + 016h], 8
jne short loc_822237
inc ecx
jmp short loc_82226a
loc_822237:
faddp st(1), st(0)
mov eax, 1
jmp short loc_822205
loc_822240:
test byte ptr [esp + 0Eh], 8
jne short loc_822237
loc_822247:
faddp st(1), st(0)
mov eax, 7
jmp short loc_822205
loc_822250:
xor ecx, ecx
jmp short loc_82226a
loc_822254:
xor ecx, ecx
and eax, 0FFFFFh
or eax, dword ptr [esp + 010h]
jne short loc_822224
lea edx, [esp + 8]
call near ptr unknown_libname_67
loc_82226a:
mov eax, dword ptr [esp + 0Ch]
mov edx, eax
and eax, 07FF00000h
and edx, 0FFFFFh
cmp eax, 07FF00000h
jne short loc_822288
or edx, dword ptr [esp + 8]
jne short loc_822240
loc_822288:
test ecx, ecx
jne short loc_822247
sub esp, 074h
mov ecx, esp
push ecx
sub esp, 010h
fstp qword ptr [esp]
fstp qword ptr [esp + 8]
wait
fnsave dword ptr [ecx + 8]
call near ptr __powhlp
add esp, 010h
pop ecx
frstor dword ptr [ecx + 8]
fld qword ptr [ecx]
add esp, 074h
test eax, eax
je near ptr unknown_libname_69
mov eax, 1
jmp near ptr loc_822205
loc_8222c3:
mov eax, dword ptr [esp + 0Ch]
and eax, 0FFFFFh
or eax, dword ptr [esp + 8]
jne near ptr loc_8221cd
fstp st(0)
mov eax, dword ptr [esp + 014h]
and eax, 07FFFFFFFh
or eax, dword ptr [esp + 010h]
je short loc_822324
call near ptr sub_822352
mov ch, byte ptr [esp + 0Fh]
shr ch, 7
test dword ptr [esp + 017h], 080h
je short loc_822313
fld tbyte ptr ds:[unk_8e3160]
db 084h,0CDh ; test ch, cl
je short loc_822309
fchs
loc_822309:
mov eax, 2
jmp near ptr loc_822205
loc_822313:
fldz
db 084h,0CDh ; test ch, cl
je near ptr unknown_libname_69
fchs
jmp near ptr unknown_libname_69
loc_822324:
fstp st(0)
fld1
jmp near ptr unknown_libname_69
loc_82232d:
fld st(1)
call near ptr sub_822352
fchs
test cl, cl
jne near ptr loc_8221da
fstp st(0)
fstp st(0)
fld tbyte ptr ds:[unk_8e3130]
mov eax, 1
jmp near ptr loc_822205
.text ends
end
