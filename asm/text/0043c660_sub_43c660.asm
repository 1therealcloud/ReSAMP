.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern sub_412a30:near
extern unk_858cb0:byte
extern unk_8594e8:byte
extern unk_8594ec:byte
public sub_43c660
public loc_43c68a
public loc_43c6ea
.text segment byte public use32 'CODE'
sub_43c660:
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fst dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_43c68a
fld dword ptr ds:[unk_8594ec]
ret
loc_43c68a:
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
jne short loc_43c6ea
mov edx, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [edi + 4]
push edx
mov edx, dword ptr [edi]
push eax
push ecx
push edx
call near ptr sub_412a30
fld dword ptr [esi]
fsub dword ptr [edi]
add esp, 018h
fld dword ptr [esi + 4]
fsub dword ptr [edi + 4]
pop edi
fld st(1)
pop esi
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fxch st(1)
fsqrt
fstp st(1)
fdivp st(1), st(0)
fmul dword ptr ds:[unk_8594ec]
ret
loc_43c6ea:
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_8594e8]
fsubr dword ptr ds:[fOne]
fmul dword ptr ds:[unk_8594ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
