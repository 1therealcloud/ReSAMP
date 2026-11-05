.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __decomp:near
extern __set_statfp:near
extern unk_859ef8:byte
extern unk_8e3598:byte
extern unk_8e35a8:byte
public __handle_exc
public loc_82e346
public loc_82e360
public loc_82e3ba
public loc_82e3c2
public loc_82e3dc
public loc_82e3e4
public loc_82e3ec
public loc_82e406
public loc_82e40e
public loc_82e416
public loc_82e430
public loc_82e436
public loc_82e438
public loc_82e440
public loc_82e45a
public loc_82e4a5
public loc_82e4b6
public loc_82e4b8
public loc_82e4d2
public loc_82e4dd
public loc_82e4e9
public loc_82e4ef
public loc_82e4f8
public loc_82e4fb
public loc_82e502
public loc_82e504
public loc_82e511
public loc_82e518
public loc_82e52f
.text segment byte public use32 'CODE'
__handle_exc:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 8]
push ebx
push esi
xor ebx, ebx
mov esi, eax
and esi, 01Fh
inc ebx
test al, 8
mov dword ptr [ebp - 4], esi
je short loc_82e346
test byte ptr [ebp + 010h], bl
je short loc_82e346
push ebx
call near ptr __set_statfp
pop ecx
and esi, 0FFFFFFF7h
jmp near ptr loc_82e518
loc_82e346:
test al, 4
je short loc_82e360
test byte ptr [ebp + 010h], 4
je short loc_82e360
push 4
call near ptr __set_statfp
pop ecx
and esi, 0FFFFFFFBh
jmp near ptr loc_82e518
loc_82e360:
db 084h,0C3h ; test bl, al
je near ptr loc_82e440
test byte ptr [ebp + 010h], 8
je near ptr loc_82e440
push 8
call near ptr __set_statfp
mov eax, dword ptr [ebp + 010h]
pop ecx
mov ecx, 0C00h
and eax, ecx
je near ptr loc_82e416
cmp eax, 0400h
je short loc_82e3ec
cmp eax, 0800h
je short loc_82e3c2
cmp eax, ecx
jne near ptr loc_82e438
mov ecx, dword ptr [ebp + 0Ch]
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_859ef8]
fld qword ptr ds:[unk_8e35a8]
fnstsw ax
test ah, 041h
je short loc_82e3ba
fchs
loc_82e3ba:
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
jmp short loc_82e436
loc_82e3c2:
mov ecx, dword ptr [ebp + 0Ch]
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_82e3dc
fld qword ptr ds:[unk_8e3598]
jmp short loc_82e3e4
loc_82e3dc:
fld qword ptr ds:[unk_8e35a8]
fchs
loc_82e3e4:
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
jmp short loc_82e436
loc_82e3ec:
mov ecx, dword ptr [ebp + 0Ch]
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_82e406
fld qword ptr ds:[unk_8e35a8]
jmp short loc_82e40e
loc_82e406:
fld qword ptr ds:[unk_8e3598]
fchs
loc_82e40e:
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
jmp short loc_82e436
loc_82e416:
mov ecx, dword ptr [ebp + 0Ch]
fld qword ptr [ecx]
fcomp qword ptr ds:[unk_859ef8]
fld qword ptr ds:[unk_8e3598]
fnstsw ax
test ah, 041h
je short loc_82e430
fchs
loc_82e430:
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
loc_82e436:
fstp qword ptr [ecx]
loc_82e438:
and esi, 0FFFFFFFEh
jmp near ptr loc_82e518
loc_82e440:
test al, 2
je near ptr loc_82e518
test byte ptr [ebp + 010h], 010h
je near ptr loc_82e518
xor esi, esi
test al, 010h
je short loc_82e45a
mov esi, ebx
loc_82e45a:
push edi
mov edi, dword ptr [ebp + 0Ch]
fld qword ptr [edi]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jnp near ptr loc_82e502
fld qword ptr [edi]
lea eax, [ebp - 8]
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __decomp
mov ecx, dword ptr [ebp - 8]
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
add ecx, 0FFFFFA00h
add esp, 0Ch
cmp ecx, 0FFFFFBCEh
jge short loc_82e4a5
fmul qword ptr ds:[unk_859ef8]
mov esi, ebx
jmp short loc_82e4f8
loc_82e4a5:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_82e4b6
mov edx, ebx
jmp short loc_82e4b8
loc_82e4b6:
xor edx, edx
loc_82e4b8:
xor eax, eax
mov al, byte ptr [ebp - 0Ah]
and eax, 0Fh
or eax, 010h
mov word ptr [ebp - 0Ah], ax
mov eax, 0FFFFFC03h
cmp ecx, eax
jge short loc_82e4ef
sub eax, ecx
loc_82e4d2:
test byte ptr [ebp - 010h], bl
je short loc_82e4dd
test esi, esi
jne short loc_82e4dd
mov esi, ebx
loc_82e4dd:
shr dword ptr [ebp - 010h], 1
test byte ptr [ebp - 0Ch], bl
je short loc_82e4e9
or byte ptr [ebp - 0Dh], 080h
loc_82e4e9:
shr dword ptr [ebp - 0Ch], 1
dec eax
jne short loc_82e4d2
loc_82e4ef:
test edx, edx
je short loc_82e4fb
fld qword ptr [ebp - 010h]
fchs
loc_82e4f8:
fstp qword ptr [ebp - 010h]
loc_82e4fb:
fld qword ptr [ebp - 010h]
fstp qword ptr [edi]
jmp short loc_82e504
loc_82e502:
mov esi, ebx
loc_82e504:
test esi, esi
pop edi
je short loc_82e511
push 010h
call near ptr __set_statfp
pop ecx
loc_82e511:
and dword ptr [ebp - 4], 0FFFFFFFDh
mov esi, dword ptr [ebp - 4]
loc_82e518:
test byte ptr [ebp + 8], 010h
je short loc_82e52f
test byte ptr [ebp + 010h], 020h
je short loc_82e52f
push 020h
call near ptr __set_statfp
pop ecx
and esi, 0FFFFFFEFh
loc_82e52f:
xor eax, eax
test esi, esi
pop esi
sete al
pop ebx
leave
ret
.text ends
end
