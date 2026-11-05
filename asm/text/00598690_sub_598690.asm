.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_598690
public loc_5987c0
public loc_5987d8
public loc_59880f
public loc_598824
public loc_598839
public loc_59884c
public loc_598861
public loc_598876
public loc_59888e
public loc_598893
public loc_598906
public loc_59890a
public loc_59891f
public loc_598922
public loc_598995
public loc_598999
public loc_5989c1
public loc_5989c4
public loc_598a34
.text segment byte public use32 'CODE'
sub_598690:
sub esp, 088h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 0A0h]
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, eax
mov ecx, dword ptr [edx]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
add eax, 0Ch
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 018h], edx
mov edx, ecx
mov dword ptr [esp + 01Ch], eax
mov eax, ecx
mov dword ptr [esp + 068h], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 044h], eax
mov eax, edx
mov dword ptr [esp + 074h], ecx
mov dword ptr [esp + 038h], ecx
mov ecx, edx
mov dword ptr [esp + 080h], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 05Ch], ecx
mov ecx, eax
mov dword ptr [esp + 08Ch], edx
mov dword ptr [esp + 050h], edx
mov edx, eax
mov dword ptr [esp + 06Ch], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 060h], edx
mov edx, ecx
mov dword ptr [esp + 090h], eax
mov dword ptr [esp + 03Ch], eax
mov eax, ecx
mov dword ptr [esp + 078h], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 054h], eax
mov eax, edx
mov dword ptr [esp + 084h], ecx
mov dword ptr [esp + 048h], ecx
mov ecx, edx
mov dword ptr [esp + 058h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 064h], edx
mov dword ptr [esp + 04Ch], ecx
mov dword ptr [esp + 040h], edx
mov ecx, eax
mov edx, eax
mov dword ptr [esp + 094h], eax
mov dword ptr [esp + 088h], ecx
mov dword ptr [esp + 07Ch], edx
mov dword ptr [esp + 070h], eax
mov dword ptr [esp + 014h], 0497423F0h
mov dword ptr [esp + 018h], 0497423F0h
mov dword ptr [esp + 01Ch], 0497423F0h
mov dword ptr [esp + 020h], 0C97423F0h
mov dword ptr [esp + 024h], 0C97423F0h
mov dword ptr [esp + 028h], 0C97423F0h
lea esi, [esp + 038h]
mov ebp, 8
xor ebx, ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5987c0:
cmp dword ptr [edi + 014h], ebx
jne short loc_5987d8
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_5987d8:
mov eax, dword ptr [edi + 014h]
push esi
push eax
lea edx, [esp + 034h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, esi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
fld dword ptr [esi]
fcomp dword ptr [esp + 020h]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_59880f
mov ecx, dword ptr [esi]
mov dword ptr [esp + 014h], ecx
loc_59880f:
fld dword ptr [esi + 4]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 5
jp short loc_598824
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 018h], edx
loc_598824:
fld dword ptr [esi + 8]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp short loc_598839
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 01Ch], eax
loc_598839:
fld dword ptr [esi]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_59884c
mov ecx, dword ptr [esi]
mov dword ptr [esp + 020h], ecx
loc_59884c:
fld dword ptr [esi + 4]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_598861
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 024h], edx
loc_598861:
fld dword ptr [esi + 8]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jne short loc_598876
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 028h], eax
loc_598876:
add esi, 0Ch
dec ebp
jne near ptr loc_5987c0
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebx
je short loc_59888e
add eax, 030h
jmp short loc_598893
loc_59888e:
mov eax, offset unk_b6f02c
loc_598893:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 014h]
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 030h], edx
fnstsw ax
test ah, 1
jne short loc_598906
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_598906
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne short loc_598906
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jp short loc_598906
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 1
jne short loc_598906
fld dword ptr [esp + 034h]
mov byte ptr [esp + 013h], 1
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jnp short loc_59890a
loc_598906:
mov byte ptr [esp + 013h], bl
loc_59890a:
push ebx
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
cmp ecx, ebx
je short loc_59891f
lea eax, [ecx + 030h]
jmp short loc_598922
loc_59891f:
add eax, 4
loc_598922:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 014h]
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 030h], edx
fnstsw ax
test ah, 1
jne short loc_598995
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_598995
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne short loc_598995
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jp short loc_598995
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 1
jne short loc_598995
fld dword ptr [esp + 034h]
mov byte ptr [esp + 012h], 1
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jnp short loc_598999
loc_598995:
mov byte ptr [esp + 012h], bl
loc_598999:
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_598a34
push 1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
cmp ecx, ebx
je short loc_5989c1
lea eax, [ecx + 030h]
jmp short loc_5989c4
loc_5989c1:
add eax, 4
loc_5989c4:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 014h]
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 030h], edx
fnstsw ax
test ah, 1
jne short loc_598a34
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_598a34
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 1
jne short loc_598a34
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jp short loc_598a34
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 1
jne short loc_598a34
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jp short loc_598a34
mov bl, 1
loc_598a34:
mov edx, dword ptr [esp + 012h]
mov ecx, dword ptr [esp + 013h]
xor eax, eax
mov al, bl
pop edi
pop esi
pop ebp
pop ebx
or eax, edx
or eax, ecx
add esp, 088h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
