.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __ftol:near
extern sub_784bb5:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_87b0f8:byte
public sub_784cb1
public loc_784cd1
public loc_784cd8
public loc_784cfc
public loc_784d04
public loc_784d51
public loc_784d97
public loc_784d9d
public loc_784dc1
public loc_784dd5
public loc_784de9
public loc_784dff
public loc_784e11
.text segment byte public use32 'CODE'
sub_784cb1:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 020h]
cmp dword ptr [ebx + 8], eax
push esi
jne near ptr loc_784d51
test eax, eax
je short loc_784cd1
add eax, eax
mov dword ptr [ebp - 4], eax
jmp short loc_784cd8
loc_784cd1:
mov dword ptr [ebp - 4], 0400h
loc_784cd8:
mov eax, dword ptr [ebp - 4]
shl eax, 2
push eax
call near ptr _Znwj
mov edx, eax
test edx, edx
pop ecx
mov dword ptr [ebp - 8], edx
jne short loc_784d04
mov ecx, dword ptr [ebp + 8]
test ecx, ecx
je short loc_784cfc
push 1
call near ptr sub_784bb5
loc_784cfc:
or eax, 0FFFFFFFFh
jmp near ptr loc_784e11
loc_784d04:
mov ecx, dword ptr [ebx + 8]
mov esi, dword ptr [ebx + 014h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
push edi
mov edi, edx
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [ebp - 4]
mov ecx, esi
sub ecx, edi
shl ecx, 2
lea edi, [edx + edi*4]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
push dword ptr [ebx + 014h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 8]
pop ecx
mov dword ptr [ebx + 014h], eax
mov dword ptr [ebx + 020h], esi
pop edi
loc_784d51:
mov esi, dword ptr [ebp + 8]
test esi, esi
je near ptr loc_784dff
mov eax, dword ptr [esi]
mov ecx, dword ptr [ebx + 010h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 4], 080h
je near ptr loc_784dff
cmp dword ptr [esi + 4], -1
jne near ptr loc_784dff
or dword ptr [esi + 018h], 020h
fldz
fcomp qword ptr [esi + 010h]
mov ecx, dword ptr [esi + 018h]
fnstsw ax
test ah, 044h
jnp short loc_784d97
fld1
fcomp qword ptr [esi + 010h]
fnstsw ax
test ah, 044h
jp short loc_784d9d
loc_784d97:
or ecx, 1
mov dword ptr [esi + 018h], ecx
loc_784d9d:
fld qword ptr [esi + 010h]
call near ptr __ftol
mov dword ptr [ebp + 8], eax
fild dword ptr [ebp + 8]
fsubr qword ptr [esi + 010h]
fabs
fcomp qword ptr ds:[unk_87b0f8]
fnstsw ax
test ah, 5
jp short loc_784dc1
or dword ptr [esi + 018h], 2
loc_784dc1:
fld qword ptr [esi + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 1
jne short loc_784dd5
or dword ptr [esi + 018h], 4
loc_784dd5:
fld qword ptr [esi + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jp short loc_784de9
or dword ptr [esi + 018h], 8
loc_784de9:
fld qword ptr [esi + 010h]
fabs
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jp short loc_784dff
or dword ptr [esi + 018h], 010h
loc_784dff:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebx + 014h]
mov dword ptr [ecx + eax*4], esi
mov eax, dword ptr [ebx + 8]
lea ecx, [eax + 1]
mov dword ptr [ebx + 8], ecx
loc_784e11:
pop esi
pop ebx
leave
ret 4
.text ends
end
