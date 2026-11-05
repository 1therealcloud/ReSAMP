.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858b3c:byte
extern unk_858b90:byte
extern unk_858c80:byte
extern unk_858ee8:byte
extern unk_85a310:byte
extern unk_863214:byte
extern unk_871d50:byte
extern unk_8d3478:byte
extern unk_8d347c:byte
extern unk_8d3480:byte
extern unk_8d3484:byte
extern unk_8d3488:byte
extern unk_8d348c:byte
extern unk_8d3494:byte
extern unk_c1cb38:byte
extern unk_c1cb3c:byte
extern unk_c1cb40:byte
public _ZN13cTransmission26CalculateDriveAccelerationERKfRhRfS1_PfS4_hh
public loc_6d0610
public loc_6d065e
public loc_6d0662
public loc_6d068e
public loc_6d0690
public loc_6d06b3
public loc_6d06c0
public loc_6d06dc
public loc_6d06f6
public loc_6d0733
public loc_6d073f
public loc_6d0745
public loc_6d0751
public loc_6d076c
public loc_6d0779
public loc_6d07ef
public loc_6d0801
public loc_6d0832
public loc_6d0861
public loc_6d0879
public loc_6d088d
public loc_6d0898
public loc_6d08cd
public loc_6d08e4
public loc_6d0911
public loc_6d0948
public loc_6d094a
public loc_6d0976
public loc_6d0993
public loc_6d09ae
public loc_6d09b0
.text segment byte public use32 'CODE'
_ZN13cTransmission26CalculateDriveAccelerationERKfRhRfS1_PfS4_hh:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax]
mov dword ptr ds:[unk_c1cb40], edx
fld dword ptr ds:[unk_c1cb40]
fcomp dword ptr [ecx + 060h]
push ebx
push ebp
push esi
push edi
fnstsw ax
test ah, 5
jnp near ptr loc_6d06b3
mov edi, dword ptr [esp + 018h]
mov bl, byte ptr [esp + 030h]
mov ebp, dword ptr [esp + 024h]
loc_6d0610:
fld dword ptr ds:[unk_c1cb40]
fcomp dword ptr [ecx + 058h]
fnstsw ax
test ah, 041h
je near ptr loc_6d06b3
mov eax, dword ptr ds:[unk_c1cb40]
mov dword ptr [ecx + 064h], eax
fld dword ptr ds:[unk_c1cb40]
mov dl, byte ptr [edi]
movzx eax, dl
lea eax, [eax + eax*2]
lea esi, [ecx + eax*4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_6d0662
test dl, dl
jne short loc_6d065e
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6d06c0
loc_6d065e:
inc dl
jmp short loc_6d0690
loc_6d0662:
fld dword ptr ds:[unk_c1cb40]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_6d06c0
test dl, dl
jbe short loc_6d06c0
cmp dl, 1
jne short loc_6d068e
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6d06c0
loc_6d068e:
dec dl
loc_6d0690:
mov byte ptr [edi], dl
fld dword ptr ds:[unk_c1cb40]
fcomp dword ptr [ecx + 060h]
xor ebp, ebp
xor bl, bl
mov byte ptr [esp + 02Ch], 0
mov dword ptr [esp + 028h], ebp
fnstsw ax
test ah, 5
jp near ptr loc_6d0610
loc_6d06b3:
fld dword ptr ds:[fZero]
pop edi
pop esi
pop ebp
pop ebx
ret 020h
loc_6d06c0:
mov dl, byte ptr [ecx + 04Ah]
cmp dl, 1
jne short loc_6d06dc
fld dword ptr ds:[fOne]
mov dword ptr [esp + 030h], 03F800000h
fld dword ptr [esp + 030h]
jmp short loc_6d0751
loc_6d06dc:
mov al, byte ptr [edi]
cmp al, 1
jae short loc_6d06f6
fld dword ptr ds:[unk_863214]
mov dword ptr [esp + 030h], 03F800000h
fld dword ptr [esp + 030h]
jmp short loc_6d0751
loc_6d06f6:
movzx eax, al
mov dword ptr [esp + 030h], eax
movzx eax, dl
fild dword ptr [esp + 030h]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [ecx + 04Ch]
test al, 1
fsub dword ptr ds:[fOne]
fild dword ptr [esp + 030h]
fsub dword ptr ds:[fOne]
fdivp st(1), st(0)
fsubr qword ptr ds:[unk_85a310]
fld st(0)
fmulp st(1), st(0)
je short loc_6d0733
fmul dword ptr ds:[unk_858c80]
jmp short loc_6d0745
loc_6d0733:
test al, 2
je short loc_6d073f
fmul dword ptr ds:[unk_858b90]
jmp short loc_6d0745
loc_6d073f:
fmul dword ptr ds:[unk_858b3c]
loc_6d0745:
fadd dword ptr ds:[fOne]
fld dword ptr ds:[fOne]
loc_6d0751:
cmp bl, 1
mov dword ptr ds:[unk_c1cb3c], 03F800000h
jne short loc_6d076c
mov eax, dword ptr ds:[unk_8d3480]
mov dword ptr ds:[unk_c1cb3c], eax
jmp short loc_6d0779
loc_6d076c:
cmp bl, 2
jne short loc_6d0779
fstp st(0)
fld dword ptr ds:[unk_8d3484]
loc_6d0779:
test ebp, ebp
fld dword ptr ds:[unk_c1cb3c]
fmul dword ptr [ecx + 050h]
mov eax, dword ptr [esp + 014h]
fmulp st(2), st(0)
fxch st(1)
fmul st(0), st(1)
fmul dword ptr ds:[unk_858ee8]
fmul dword ptr [eax]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fst dword ptr ds:[unk_c1cb38]
fstp st(1)
je near ptr loc_6d0911
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_6d0911
mov al, byte ptr [esp + 02Ch]
test al, al
jne short loc_6d0801
mov edx, dword ptr [esp + 014h]
fld dword ptr [edx]
fabs
fdiv dword ptr [ecx + 054h]
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_8d3478]
fadd dword ptr [ebp]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6d07ef
fstp st(0)
fld dword ptr ds:[fOne]
loc_6d07ef:
mov eax, dword ptr [esp + 028h]
fstp dword ptr [ebp]
mov dword ptr [eax], 03DCCCCCDh
jmp near ptr loc_6d0911
loc_6d0801:
mov al, byte ptr [edi]
test al, al
jne short loc_6d0832
movzx edx, dl
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
fdivr dword ptr [ecx + 058h]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_871d50]
fmulp st(1), st(0)
fld dword ptr ds:[unk_c1cb40]
fsubr st(0), st(1)
fxch st(1)
fsub dword ptr [ecx + 8]
jmp short loc_6d0879
loc_6d0832:
cmp al, 1
jne short loc_6d0861
movzx eax, dl
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fdivr dword ptr [ecx + 058h]
fld dword ptr ds:[fOne]
fsub dword ptr ds:[unk_871d50]
fmulp st(1), st(0)
fld dword ptr ds:[unk_c1cb40]
fadd st(0), st(1)
fxch st(1)
fadd dword ptr [ecx + 010h]
jmp short loc_6d0879
loc_6d0861:
fld dword ptr ds:[unk_c1cb40]
movzx eax, al
lea edx, [eax + eax*2]
lea eax, [ecx + edx*4]
fsub dword ptr [eax + 8]
fld dword ptr [eax + 4]
fsub dword ptr [eax + 8]
loc_6d0879:
cmp bl, 1
fdivp st(1), st(0)
fld st(0)
fsub dword ptr [ebp]
jne short loc_6d088d
fmul dword ptr ds:[unk_8d3488]
jmp short loc_6d0898
loc_6d088d:
cmp bl, 2
jne short loc_6d0898
fmul dword ptr ds:[unk_8d348c]
loc_6d0898:
fmul dword ptr [ecx + 054h]
fsubr dword ptr ds:[fOne]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jnp short loc_6d08cd
fld st(0)
fld dword ptr ds:[unk_858b1c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_6d08cd
fstp st(0)
fld dword ptr ds:[unk_858b1c]
jmp short loc_6d08e4
loc_6d08cd:
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6d08e4
fstp st(0)
fld dword ptr ds:[fOne]
loc_6d08e4:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 028h]
fsub dword ptr ds:[unk_8d347c]
fmulp st(1), st(0)
fld dword ptr ds:[unk_8d347c]
fmul dword ptr [eax]
faddp st(1), st(0)
fxch st(2)
fmul st(0), st(2)
fst dword ptr ds:[unk_c1cb38]
fxch st(2)
fstp dword ptr [eax]
fstp dword ptr [ebp]
loc_6d0911:
movzx eax, byte ptr [edi]
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*4]
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6d094a
fld dword ptr ds:[unk_c1cb3c]
fmul dword ptr [ecx]
fld dword ptr ds:[unk_c1cb40]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6d0948
fsub dword ptr ds:[unk_c1cb40]
jmp short loc_6d0976
loc_6d0948:
fstp st(0)
loc_6d094a:
fld dword ptr [ecx]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6d09b0
fld dword ptr ds:[unk_c1cb3c]
fmul dword ptr [ecx]
fld dword ptr ds:[unk_c1cb40]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6d09ae
fsubr dword ptr ds:[unk_c1cb40]
loc_6d0976:
fdiv dword ptr ds:[unk_8d3494]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6d0993
fstp st(0)
fld dword ptr ds:[fOne]
loc_6d0993:
fld dword ptr ds:[fOne]
pop edi
fsub st(0), st(1)
pop esi
pop ebp
pop ebx
fmulp st(2), st(0)
fxch st(1)
fst dword ptr ds:[unk_c1cb38]
fstp st(1)
ret 020h
loc_6d09ae:
fstp st(0)
loc_6d09b0:
pop edi
pop esi
pop ebp
pop ebx
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
