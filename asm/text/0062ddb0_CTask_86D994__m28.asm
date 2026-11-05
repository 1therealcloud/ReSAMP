.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_6289f0:near
extern sub_628a70:near
extern unk_858cc8:byte
public CTask_86D994__m28
public loc_62ddcf
public loc_62ddee
public loc_62de2c
public loc_62de3b
public loc_62de3e
public loc_62de8d
public loc_62dea4
public loc_62debd
public loc_62decc
public loc_62decf
public loc_62df16
.text segment byte public use32 'CODE'
CTask_86D994__m28:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Dh]
test al, al
mov ebx, dword ptr [esi + 8]
je short loc_62ddcf
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
pop esi
pop ebx
ret 4
loc_62ddcf:
mov edx, dword ptr [esi + 010h]
fld dword ptr [edx + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_62ddee
xor ebx, ebx
pop esi
mov eax, ebx
pop ebx
ret 4
loc_62ddee:
mov eax, dword ptr [ebx]
push edi
mov ecx, ebx
call dword ptr [eax + 010h]
sub eax, 0387h
je near ptr loc_62dea4
sub eax, 4
je near ptr loc_62dea4
sub eax, 070h
jne near ptr loc_62df16
mov edi, dword ptr [esp + 010h]
push edi
mov ecx, esi
call near ptr sub_6289f0
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_62de2c
lea edx, [edi + 4]
loc_62de2c:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62de3b
lea eax, [ecx + 030h]
jmp short loc_62de3e
loc_62de3b:
add eax, 4
loc_62de3e:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 020h]
fadd dword ptr ds:[unk_858cc8]
fcompp
fnstsw ax
test ah, 5
jp short loc_62de8d
push edi
push 038Bh
mov ecx, esi
call near ptr sub_628a70
pop edi
pop esi
mov ebx, eax
pop ebx
ret 4
loc_62de8d:
fld dword ptr [esi + 020h]
mov eax, dword ptr [esi + 8]
fld dword ptr [esi + 024h]
pop edi
fstp dword ptr [eax + 010h]
pop esi
fstp dword ptr [eax + 014h]
mov eax, ebx
pop ebx
ret 4
loc_62dea4:
mov edi, dword ptr [esp + 010h]
push edi
mov ecx, esi
call near ptr sub_6289f0
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_62debd
lea edx, [edi + 4]
loc_62debd:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_62decc
lea eax, [ecx + 030h]
jmp short loc_62decf
loc_62decc:
add eax, 4
loc_62decf:
fld dword ptr [eax]
fsub dword ptr [edx]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld dword ptr [esi + 020h]
fld st(1)
fmul st(0), st(2)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_62df16
push edi
push 03FBh
mov ecx, esi
call near ptr sub_628a70
mov ebx, eax
loc_62df16:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h
.text ends
end
