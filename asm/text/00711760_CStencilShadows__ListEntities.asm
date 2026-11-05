.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity11GetColModelEv:near
extern __ftol2:near
extern _floor:near
extern sub_710ba0:near
extern sub_711160:near
extern sub_7111f0:near
extern sub_711280:near
extern sub_711310:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b40:byte
extern unk_8598b0:byte
extern unk_b992c0:byte
extern unk_c6a168:byte
extern unk_c6a16c:byte
public CStencilShadows__ListEntities
public loc_711780
public loc_7117b8
public loc_7117bd
public loc_7117c3
public loc_7117cd
public loc_7117e0
public loc_711816
public loc_711834
public loc_71185b
public loc_711862
public loc_71186c
public loc_711894
public loc_71190a
public loc_711925
public loc_7119c2
public loc_7119ce
public loc_711a14
public loc_711a16
public loc_711a5f
public loc_711a67
public loc_711aae
public loc_711ab3
public loc_711acb
public loc_711ad9
public loc_711af0
public loc_711b08
public loc_711b1c
public loc_711b2a
public loc_711b40
public loc_711b8a
public loc_711bd6
public loc_711bf3
public loc_711bfe
public loc_711c33
public loc_711c3b
public loc_711c60
public loc_711caa
public loc_711cf2
public loc_711d10
public loc_711d1b
public loc_711d48
public loc_711d50
public loc_711d69
public loc_711d80
.text segment byte public use32 'CODE'
CStencilShadows__ListEntities:
mov al, byte ptr [esp + 8]
sub esp, 01Ch
test al, al
push ebx
push ebp
push esi
push edi
je short loc_7117cd
mov ecx, dword ptr ds:[unk_c6a16c]
test ecx, ecx
je short loc_7117c3
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_711780:
mov eax, dword ptr [ecx]
test eax, eax
mov esi, dword ptr [ecx + 014h]
je short loc_7117b8
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 4
jne short loc_7117bd
mov edx, dword ptr [eax + 01Ch]
shr edx, 7
not dl
test dl, 1
jne short loc_7117b8
mov eax, dword ptr [eax + 0140h]
mov edx, eax
shr edx, 6
test dl, 1
jne short loc_7117b8
shr eax, 0Ah
test al, 1
je short loc_7117bd
loc_7117b8:
call near ptr sub_711310
loc_7117bd:
test esi, esi
mov ecx, esi
jne short loc_711780
loc_7117c3:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 01Ch
ret
loc_7117cd:
mov edi, dword ptr ds:[unk_c6a16c]
test edi, edi
mov esi, dword ptr [esp + 030h]
je near ptr loc_71186c
nop
loc_7117e0:
mov ebx, dword ptr [edi]
test ebx, ebx
mov ebp, dword ptr [edi + 014h]
je short loc_71185b
mov al, byte ptr [ebx + 036h]
and al, 7
cmp al, 4
jne short loc_711816
mov ecx, dword ptr [ebx + 01Ch]
shr ecx, 7
not cl
test cl, 1
jne short loc_71185b
mov eax, dword ptr [ebx + 0140h]
mov edx, eax
shr edx, 6
test dl, 1
jne short loc_71185b
shr eax, 0Ah
test al, 1
jne short loc_71185b
loc_711816:
movzx eax, byte ptr [edi + 6]
dec eax
je short loc_711834
dec eax
jne short loc_711862
call near ptr sub_7111f0
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 041h
jne short loc_711862
jmp short loc_71185b
loc_711834:
call near ptr sub_711160
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 041h
je short loc_71185b
mov bl, byte ptr [ebx + 02Fh]
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx eax, bl
cmp eax, ecx
je short loc_711862
cmp bl, 0Dh
je short loc_711862
loc_71185b:
mov ecx, edi
call near ptr sub_711310
loc_711862:
test ebp, ebp
mov edi, ebp
jne near ptr loc_7117e0
loc_71186c:
mov eax, dword ptr ds:[unk_c6a168]
test eax, eax
je near ptr loc_7117c3
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov eax, dword ptr [ebp + 8]
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 018h], eax
jle near ptr loc_711925
mov dword ptr [esp + 034h], edi
loc_711894:
mov ecx, dword ptr [ebp + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_71190a
mov ebx, dword ptr [ebp]
add ebx, dword ptr [esp + 034h]
je short loc_71190a
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
test eax, eax
je short loc_71190a
mov eax, dword ptr [eax + 02Ch]
test eax, eax
je short loc_71190a
test byte ptr [eax + 7], 4
je short loc_71190a
mov eax, dword ptr [ebx + 0B0h]
test eax, eax
je short loc_71190a
push ebx
call near ptr sub_710ba0
add esp, 4
test eax, eax
jne short loc_71190a
call near ptr sub_7111f0
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 041h
jp short loc_71190a
mov ecx, dword ptr ds:[unk_c6a168]
test ecx, ecx
je near ptr loc_711d80
push 2
push ebx
call near ptr sub_711280
mov eax, dword ptr ds:[unk_c6a168]
test eax, eax
je near ptr loc_711d80
loc_71190a:
mov ecx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 018h]
inc edi
add ecx, 0A18h
cmp edi, eax
mov dword ptr [esp + 034h], ecx
jl near ptr loc_711894
loc_711925:
mov eax, dword ptr ds:[unk_c6a168]
test eax, eax
je near ptr loc_7117c3
mov edx, esi
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov dword ptr [esp + 020h], eax
fld dword ptr [esp + 020h]
fsub dword ptr ds:[unk_858b40]
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 024h]
mov edx, dword ptr [edx + 8]
fsub dword ptr ds:[unk_858b40]
sub esp, 8
mov dword ptr [esp + 030h], edx
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 028h]
fadd dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 02Ch]
fadd dword ptr ds:[unk_858b40]
fstp dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 03Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_7119c2
fld dword ptr [esp + 034h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, eax
mov dword ptr [esp + 010h], ebp
jmp short loc_7119ce
loc_7119c2:
mov dword ptr [esp + 010h], 0
mov ebp, dword ptr [esp + 010h]
loc_7119ce:
fld dword ptr [esp + 018h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 03Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_711a14
fld dword ptr [esp + 034h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov edi, eax
jmp short loc_711a16
loc_711a14:
xor edi, edi
loc_711a16:
fld dword ptr [esp + 014h]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 03Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_711a5f
fld dword ptr [esp + 034h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 034h], eax
jmp short loc_711a67
loc_711a5f:
mov dword ptr [esp + 034h], 077h
loc_711a67:
fld dword ptr [esp + 01Ch]
sub esp, 8
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fst dword ptr [esp + 01Ch]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, 077h
jge short loc_711aae
fld dword ptr [esp + 014h]
sub esp, 8
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebx, eax
jmp short loc_711ab3
loc_711aae:
mov ebx, 077h
loc_711ab3:
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov dword ptr [esp + 018h], ebx
jae short loc_711acb
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_711ad9
loc_711acb:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_711ad9:
cmp edi, ebx
mov eax, edi
mov dword ptr [esp + 014h], eax
jg near ptr loc_7117c3
jmp short loc_711af0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_711af0:
cmp ebp, dword ptr [esp + 034h]
jg near ptr loc_711d69
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
mov dword ptr [esp + 01Ch], ecx
loc_711b08:
xor ecx, ecx
test ebp, ebp
setle cl
dec ecx
and ecx, ebp
cmp ecx, 077h
jl short loc_711b1c
mov ecx, 077h
loc_711b1c:
mov eax, dword ptr [esp + 01Ch]
cmp eax, 077h
jl short loc_711b2a
mov eax, 077h
loc_711b2a:
imul eax, eax, 078h
add eax, ecx
mov edi, dword ptr [eax*8 + _ZN6CWorld11ms_aSectorsE]
test edi, edi
je near ptr loc_711c3b
mov edi, edi
loc_711b40:
mov ebx, dword ptr [edi]
mov eax, dword ptr [ebx + 01Ch]
test eax, 04000000h
mov edi, dword ptr [edi + 4]
jne near ptr loc_711c33
mov dl, byte ptr [ebx + 036h]
and dl, 7
cmp dl, 4
jne short loc_711b8a
shr eax, 7
not al
test al, 1
jne near ptr loc_711c33
mov eax, dword ptr [ebx + 0140h]
mov ecx, eax
shr ecx, 6
test cl, 1
jne near ptr loc_711c33
shr eax, 0Ah
test al, 1
jne near ptr loc_711c33
loc_711b8a:
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
test eax, eax
je near ptr loc_711c33
mov eax, dword ptr [eax + 02Ch]
test eax, eax
je near ptr loc_711c33
test byte ptr [eax + 7], 4
je near ptr loc_711c33
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ebx + 02Ch], ax
je near ptr loc_711c33
mov word ptr [ebx + 02Ch], ax
mov al, byte ptr [ebx + 02Fh]
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx edx, al
cmp edx, ecx
je short loc_711bd6
cmp al, 0Dh
jne short loc_711c33
loc_711bd6:
movsx eax, word ptr [ebx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp al, 1
jne short loc_711c33
mov eax, dword ptr ds:[unk_c6a16c]
test eax, eax
je short loc_711bfe
loc_711bf3:
cmp dword ptr [eax], ebx
je short loc_711c33
mov eax, dword ptr [eax + 014h]
test eax, eax
jne short loc_711bf3
loc_711bfe:
call near ptr sub_711160
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 041h
jp short loc_711c33
mov ecx, dword ptr ds:[unk_c6a168]
test ecx, ecx
je near ptr loc_711d80
push 1
push ebx
call near ptr sub_711280
mov eax, dword ptr ds:[unk_c6a168]
test eax, eax
je near ptr loc_711d80
loc_711c33:
test edi, edi
jne near ptr loc_711b40
loc_711c3b:
mov eax, dword ptr [esp + 014h]
and eax, 0Fh
mov ecx, ebp
shl eax, 4
and ecx, 0Fh
add eax, ecx
lea edx, [eax + eax*2]
mov edi, dword ptr [edx*4 + unk_b992c0]
test edi, edi
je near ptr loc_711d50
mov edi, edi
loc_711c60:
mov ebx, dword ptr [edi]
mov eax, dword ptr [ebx + 01Ch]
test eax, 04000000h
mov edi, dword ptr [edi + 4]
jne near ptr loc_711d48
mov cl, byte ptr [ebx + 036h]
and cl, 7
cmp cl, 4
jne short loc_711caa
shr eax, 7
not al
test al, 1
jne near ptr loc_711d48
mov eax, dword ptr [ebx + 0140h]
mov edx, eax
shr edx, 6
test dl, 1
jne near ptr loc_711d48
shr eax, 0Ah
test al, 1
jne near ptr loc_711d48
loc_711caa:
mov ecx, ebx
call near ptr _ZN7CEntity11GetColModelEv
test eax, eax
je near ptr loc_711d48
mov eax, dword ptr [eax + 02Ch]
test eax, eax
je near ptr loc_711d48
test byte ptr [eax + 7], 4
je near ptr loc_711d48
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [ebx + 02Ch], ax
je short loc_711d48
mov word ptr [ebx + 02Ch], ax
mov al, byte ptr [ebx + 02Fh]
mov edx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx ecx, al
cmp ecx, edx
je short loc_711cf2
cmp al, 0Dh
jne short loc_711d48
loc_711cf2:
movsx edx, word ptr [ebx + 022h]
mov ecx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp al, 1
jne short loc_711d48
mov eax, dword ptr ds:[unk_c6a16c]
test eax, eax
je short loc_711d1b
nop
loc_711d10:
cmp dword ptr [eax], ebx
je short loc_711d48
mov eax, dword ptr [eax + 014h]
test eax, eax
jne short loc_711d10
loc_711d1b:
call near ptr sub_711160
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 041h
jp short loc_711d48
mov ecx, dword ptr ds:[unk_c6a168]
test ecx, ecx
je short loc_711d80
push 1
push ebx
call near ptr sub_711280
mov eax, dword ptr ds:[unk_c6a168]
test eax, eax
je short loc_711d80
loc_711d48:
test edi, edi
jne near ptr loc_711c60
loc_711d50:
mov eax, dword ptr [esp + 034h]
inc ebp
cmp ebp, eax
jle near ptr loc_711b08
mov ebp, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 018h]
loc_711d69:
inc eax
cmp eax, ebx
mov dword ptr [esp + 014h], eax
jle near ptr loc_711af0
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 01Ch
ret
loc_711d80:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
