.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix:near
extern __ftol2:near
extern unk_858628:byte
extern unk_858b40:byte
extern unk_858b90:byte
extern unk_858c4c:byte
extern unk_858c84:byte
extern unk_859c30:byte
extern unk_859c34:byte
extern unk_859c38:byte
extern unk_859c3c:byte
extern unk_b6ec20:byte
public sub_45b730
public loc_45b769
public loc_45b7a0
public loc_45b7a7
public loc_45b7d3
public loc_45b7eb
public loc_45b7ee
public loc_45b828
public loc_45b840
public loc_45b843
public loc_45b87d
public loc_45b895
public loc_45b898
public loc_45b91a
public loc_45b930
public loc_45b93c
public loc_45ba2a
public loc_45ba36
public loc_45ba41
public loc_45ba4d
public loc_45ba59
public loc_45ba65
.text segment byte public use32 'CODE'
sub_45b730:
mov al, byte ptr [esp + 8]
push ebx
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 010h]
mov byte ptr [esi + 1], al
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZN27CCompressedMatrixNotAligned22CompressFromFullMatrixER7CMatrix
fld dword ptr [edi + 04C0h]
fld dword ptr ds:[unk_858c4c]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_45b769
fstp st(0)
fld dword ptr ds:[unk_858c4c]
loc_45b769:
fmul dword ptr ds:[unk_858c84]
call near ptr __ftol2
mov byte ptr [esi + 2], al
fld dword ptr [edi + 049Ch]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov byte ptr [esi + 3], al
mov eax, dword ptr [edi + 0590h]
test eax, eax
jne short loc_45b7a0
mov edx, dword ptr [edi + 05B4h]
mov dword ptr [esi + 01Ch], edx
jmp short loc_45b7a7
loc_45b7a0:
mov dword ptr [esi + 01Ch], 0
loc_45b7a7:
fld dword ptr ds:[unk_858b90]
fcomp dword ptr [edi + 044h]
fnstsw ax
test ah, 5
jnp short loc_45b7d3
fld dword ptr [edi + 044h]
fld dword ptr ds:[unk_859c3c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b7d3
fld dword ptr ds:[unk_859c3c]
jmp short loc_45b7ee
loc_45b7d3:
fld dword ptr ds:[unk_858b90]
fcomp dword ptr [edi + 044h]
fnstsw ax
test ah, 5
jp short loc_45b7eb
fld dword ptr ds:[unk_858b90]
jmp short loc_45b7ee
loc_45b7eb:
fld dword ptr [edi + 044h]
loc_45b7ee:
fmul dword ptr ds:[unk_859c38]
call near ptr __ftol2
fld dword ptr ds:[unk_858b90]
mov byte ptr [esi + 020h], al
fcomp dword ptr [edi + 048h]
fnstsw ax
test ah, 5
jnp short loc_45b828
fld dword ptr [edi + 048h]
fld dword ptr ds:[unk_859c3c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b828
fld dword ptr ds:[unk_859c3c]
jmp short loc_45b843
loc_45b828:
fld dword ptr ds:[unk_858b90]
fcomp dword ptr [edi + 048h]
fnstsw ax
test ah, 5
jp short loc_45b840
fld dword ptr ds:[unk_858b90]
jmp short loc_45b843
loc_45b840:
fld dword ptr [edi + 048h]
loc_45b843:
fmul dword ptr ds:[unk_859c38]
call near ptr __ftol2
fld dword ptr ds:[unk_858b90]
mov byte ptr [esi + 021h], al
fcomp dword ptr [edi + 04Ch]
fnstsw ax
test ah, 5
jnp short loc_45b87d
fld dword ptr [edi + 04Ch]
fld dword ptr ds:[unk_859c3c]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_45b87d
fld dword ptr ds:[unk_859c3c]
jmp short loc_45b898
loc_45b87d:
fld dword ptr ds:[unk_858b90]
fcomp dword ptr [edi + 04Ch]
fnstsw ax
test ah, 5
jp short loc_45b895
fld dword ptr ds:[unk_858b90]
jmp short loc_45b898
loc_45b895:
fld dword ptr [edi + 04Ch]
loc_45b898:
fmul dword ptr ds:[unk_859c38]
call near ptr __ftol2
mov bl, byte ptr [esi + 02Fh]
mov byte ptr [esi + 022h], al
mov ax, word ptr [edi + 022h]
mov word ptr [esi + 01Ah], ax
mov cl, byte ptr [edi + 0434h]
mov byte ptr [esi + 02Dh], cl
mov dl, byte ptr [edi + 0435h]
mov byte ptr [esi + 02Eh], dl
mov eax, dword ptr [edi + 01Ch]
shr eax, 7
shl al, 1
xor al, bl
and al, 2
mov cl, bl
xor cl, al
mov byte ptr [esi + 02Fh], cl
mov eax, dword ptr [edi + 01Ch]
shr eax, 01Eh
shl al, 2
xor al, cl
mov bl, 4
and al, bl
xor al, cl
mov byte ptr [esi + 02Fh], al
mov ecx, dword ptr [edi + 01Ch]
shr ecx, 01Fh
shl cl, 3
xor cl, al
and cl, 8
xor cl, al
push 0
push -1
mov byte ptr [esi + 02Fh], cl
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_45b91a
mov al, byte ptr ds:[unk_b6ec20]
test al, al
je short loc_45b91a
and byte ptr [esi + 02Fh], 0FDh
loc_45b91a:
cmp word ptr [edi + 022h], 01B0h
jne short loc_45b930
fld dword ptr [edi + 094Ch]
fmul dword ptr ds:[unk_859c34]
jmp short loc_45b93c
loc_45b930:
fld dword ptr [edi + 0494h]
fmul dword ptr ds:[unk_858b40]
loc_45b93c:
call near ptr __ftol2
mov byte ptr [esi + 023h], al
mov eax, dword ptr [edi + 0590h]
test eax, eax
jne near ptr loc_45ba65
fld dword ptr [edi + 07D4h]
fmul dword ptr ds:[unk_858b40]
call near ptr __ftol2
mov byte ptr [esi + 024h], al
fld dword ptr [edi + 0828h]
fmul dword ptr ds:[unk_859c34]
call near ptr __ftol2
mov byte ptr [esi + 028h], al
fld dword ptr [edi + 07D8h]
fmul dword ptr ds:[unk_858b40]
call near ptr __ftol2
mov byte ptr [esi + 025h], al
fld dword ptr [edi + 082Ch]
fmul dword ptr ds:[unk_859c34]
call near ptr __ftol2
mov byte ptr [esi + 029h], al
fld dword ptr [edi + 07DCh]
fmul dword ptr ds:[unk_858b40]
call near ptr __ftol2
mov byte ptr [esi + 026h], al
fld dword ptr [edi + 0830h]
fmul dword ptr ds:[unk_859c34]
call near ptr __ftol2
mov byte ptr [esi + 02Ah], al
fld dword ptr [edi + 07E0h]
fmul dword ptr ds:[unk_858b40]
call near ptr __ftol2
mov byte ptr [esi + 027h], al
fld dword ptr [edi + 0834h]
fmul dword ptr ds:[unk_859c34]
call near ptr __ftol2
mov byte ptr [esi + 02Bh], al
fld dword ptr [edi + 05F4h]
fmul dword ptr ds:[unk_859c30]
call near ptr __ftol2
mov byte ptr [esi + 018h], al
fld dword ptr [edi + 060Ch]
fmul dword ptr ds:[unk_859c30]
call near ptr __ftol2
mov byte ptr [esi + 019h], al
mov byte ptr [esi + 02Ch], 0
cmp byte ptr [edi + 05A9h], bl
jne short loc_45ba2a
mov byte ptr [esi + 02Ch], 1
loc_45ba2a:
cmp byte ptr [edi + 05AAh], bl
jne short loc_45ba36
or byte ptr [esi + 02Ch], 2
loc_45ba36:
cmp byte ptr [edi + 05ABh], bl
jne short loc_45ba41
or byte ptr [esi + 02Ch], bl
loc_45ba41:
cmp byte ptr [edi + 05ACh], bl
jne short loc_45ba4d
or byte ptr [esi + 02Ch], 8
loc_45ba4d:
cmp byte ptr [edi + 05ADh], bl
jne short loc_45ba59
or byte ptr [esi + 02Ch], 010h
loc_45ba59:
cmp byte ptr [edi + 05AEh], bl
jne short loc_45ba65
or byte ptr [esi + 02Ch], 020h
loc_45ba65:
mov edx, dword ptr [edi + 040h]
mov bl, byte ptr [esi + 02Fh]
shr edx, 01Dh
xor dl, bl
mov al, bl
and dl, 1
xor al, dl
mov byte ptr [esi + 02Fh], al
mov al, byte ptr [edi + 0594h]
pop edi
mov byte ptr [esi + 030h], al
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
