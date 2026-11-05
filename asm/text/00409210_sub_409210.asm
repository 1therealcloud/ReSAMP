.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b3c:byte
extern unk_b7d0bc:byte
extern unk_b992c0:byte
public sub_409210
public loc_409266
public loc_409280
public loc_4092ce
public loc_4092e4
public loc_4092f4
public loc_409306
public loc_40930e
public loc_409330
public loc_409342
public loc_40934a
public loc_409356
public loc_409362
public loc_409372
public loc_409384
public loc_40938c
.text segment byte public use32 'CODE'
sub_409210:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 020h]
fld dword ptr [esi]
push edi
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 018h], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
xor edx, edx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 024h], edx
loc_409266:
mov eax, dword ptr [esp + 010h]
xor edi, edi
sub eax, edx
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fabs
fstp dword ptr [esp + 014h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_409280:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jnp near ptr loc_40938c
mov ecx, dword ptr [esp + 018h]
sub ecx, edi
mov dword ptr [esp + 01Ch], ecx
fild dword ptr [esp + 01Ch]
fabs
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jnp near ptr loc_40938c
xor eax, eax
test edx, edx
setle al
dec eax
and eax, edx
mov ebp, eax
mov ecx, eax
cmp ecx, 077h
jl short loc_4092ce
mov ecx, 077h
loc_4092ce:
xor ebx, ebx
test edi, edi
setle bl
dec ebx
and ebx, edi
mov eax, ebx
cmp eax, 077h
jl short loc_4092e4
mov eax, 077h
loc_4092e4:
imul eax, eax, 078h
add eax, ecx
mov esi, dword ptr [eax*8 + _ZN6CWorld11ms_aSectorsE]
test esi, esi
je short loc_40930e
loc_4092f4:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 01Ch]
test ah, 024h
mov esi, dword ptr [esi + 4]
jne short loc_409306
mov edx, dword ptr [ecx]
call dword ptr [edx + 020h]
loc_409306:
test esi, esi
jne short loc_4092f4
mov edx, dword ptr [esp + 024h]
loc_40930e:
mov eax, edi
and eax, 0Fh
mov ecx, edx
shl eax, 4
and ecx, 0Fh
add eax, ecx
lea eax, [eax + eax*2]
mov esi, dword ptr [eax*4 + unk_b992c0]
test esi, esi
je short loc_40934a
jmp short loc_409330
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_409330:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 01Ch]
test ah, 024h
mov esi, dword ptr [esi + 4]
jne short loc_409342
mov edx, dword ptr [ecx]
call dword ptr [edx + 020h]
loc_409342:
test esi, esi
jne short loc_409330
mov edx, dword ptr [esp + 024h]
loc_40934a:
mov ecx, ebp
cmp ecx, 077h
jl short loc_409356
mov ecx, 077h
loc_409356:
mov eax, ebx
cmp eax, 077h
jl short loc_409362
mov eax, 077h
loc_409362:
imul eax, eax, 078h
add eax, ecx
mov esi, dword ptr [eax*8 + unk_b7d0bc]
test esi, esi
je short loc_40938c
loc_409372:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 01Ch]
test ah, 024h
mov esi, dword ptr [esi + 4]
jne short loc_409384
mov eax, dword ptr [ecx]
call dword ptr [eax + 020h]
loc_409384:
test esi, esi
jne short loc_409372
mov edx, dword ptr [esp + 024h]
loc_40938c:
inc edi
cmp edi, 078h
jl near ptr loc_409280
inc edx
cmp edx, 078h
mov dword ptr [esp + 024h], edx
jl near ptr loc_409266
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
