.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
extern sub_429a70:near
extern unk_858b40:byte
extern unk_858b44:byte
extern unk_858f80:byte
extern unk_858fe8:byte
public sub_42aad0
public loc_42aaee
public loc_42aafb
public loc_42ab07
public loc_42ab0a
public loc_42ab14
public loc_42ab46
public loc_42ab49
public loc_42ab5d
public loc_42ab64
public loc_42ab74
public loc_42ab7b
public loc_42ab84
public loc_42ab87
public loc_42ab94
public loc_42ab9d
public loc_42aba4
public loc_42abb1
public loc_42abbe
public loc_42abc5
public loc_42abfe
public loc_42ac01
public loc_42ac19
public loc_42ac45
public loc_42ac4d
public loc_42ac4f
public loc_42ac5b
public loc_42ac5e
public loc_42aca3
.text segment byte public use32 'CODE'
sub_42aad0:
sub esp, 010h
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
mov eax, dword ptr [ebp + 041Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
push esi
push edi
lea edi, [ecx + 030h]
jne short loc_42aaee
lea edi, [eax + 4]
loc_42aaee:
mov edx, dword ptr [ebp + 014h]
test edx, edx
lea esi, [edx + 030h]
jne short loc_42aafb
lea esi, [ebp + 4]
loc_42aafb:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_42ab07
add ecx, 030h
jmp short loc_42ab0a
loc_42ab07:
lea ecx, [eax + 4]
loc_42ab0a:
test edx, edx
lea eax, [edx + 030h]
jne short loc_42ab14
lea eax, [ebp + 4]
loc_42ab14:
fld dword ptr [edi + 4]
sub esp, 8
fsub dword ptr [esi + 4]
fstp dword ptr [esp + 4]
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov ecx, dword ptr [ebp + 041Ch]
fstp dword ptr [esp + 024h]
mov eax, dword ptr [ecx + 014h]
add esp, 8
test eax, eax
je short loc_42ab46
add eax, 030h
jmp short loc_42ab49
loc_42ab46:
lea eax, [ecx + 4]
loc_42ab49:
mov edi, dword ptr [ebp + 014h]
test edi, edi
mov dword ptr [esp + 014h], eax
je short loc_42ab5d
lea edx, [edi + 030h]
mov dword ptr [esp + 018h], edx
jmp short loc_42ab64
loc_42ab5d:
lea eax, [ebp + 4]
mov dword ptr [esp + 018h], eax
loc_42ab64:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_42ab74
add eax, 030h
mov dword ptr [esp + 010h], eax
jmp short loc_42ab7b
loc_42ab74:
lea edx, [ecx + 4]
mov dword ptr [esp + 010h], edx
loc_42ab7b:
test edi, edi
je short loc_42ab84
lea ebp, [edi + 030h]
jmp short loc_42ab87
loc_42ab84:
add ebp, 4
loc_42ab87:
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea ebx, [eax + 030h]
jne short loc_42ab94
lea ebx, [ecx + 4]
loc_42ab94:
test edi, edi
je short loc_42ab9d
lea esi, [edi + 030h]
jmp short loc_42aba4
loc_42ab9d:
mov esi, dword ptr [esp + 024h]
add esi, 4
loc_42aba4:
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_42abb1
lea edx, [ecx + 4]
loc_42abb1:
test edi, edi
je short loc_42abbe
lea eax, [edi + 030h]
mov edi, dword ptr [esp + 024h]
jmp short loc_42abc5
loc_42abbe:
mov edi, dword ptr [esp + 024h]
lea eax, [edi + 4]
loc_42abc5:
fld dword ptr [edx + 4]
mov edx, dword ptr [esp + 014h]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 010h]
fld dword ptr [ebx + 4]
fsub dword ptr [esi + 4]
fmulp st(1), st(0)
fld dword ptr [eax]
mov eax, dword ptr [esp + 018h]
fsub dword ptr [ebp]
fld dword ptr [edx]
fsub dword ptr [eax]
mov eax, dword ptr [ecx + 014h]
test eax, eax
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 024h]
je short loc_42abfe
add eax, 030h
jmp short loc_42ac01
loc_42abfe:
lea eax, [ecx + 4]
loc_42ac01:
fld dword ptr [eax + 8]
fcom dword ptr ds:[unk_858b44]
fnstsw ax
test ah, 041h
je short loc_42ac19
fstp st(0)
fld dword ptr ds:[unk_858b44]
loc_42ac19:
fst dword ptr [edi + 09A8h]
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_42ac4d
fcom dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 041h
je short loc_42ac45
fstp st(0)
fld dword ptr ds:[unk_858fe8]
loc_42ac45:
fstp dword ptr [edi + 09A8h]
jmp short loc_42ac4f
loc_42ac4d:
fstp st(0)
loc_42ac4f:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_42ac5b
add eax, 030h
jmp short loc_42ac5e
loc_42ac5b:
lea eax, [ecx + 4]
loc_42ac5e:
mov edx, dword ptr [eax]
lea ecx, [edi + 03ECh]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], eax
mov ecx, dword ptr [esp + 024h]
push 1
push ecx
push edx
push edi
call near ptr sub_429a70
fld dword ptr [edi + 04C0h]
fcomp dword ptr ds:[unk_858f80]
add esp, 010h
fnstsw ax
test ah, 5
jp short loc_42aca3
mov byte ptr [edi + 03BAh], 02Ah
loc_42aca3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
