.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation:near
extern fZero:byte
public _RtAnimInterpolatorAddAnimTime
public loc_7cd940
public loc_7cd942
public loc_7cd967
public loc_7cd983
public loc_7cd985
public loc_7cd9aa
public loc_7cd9ac
public loc_7cd9c3
public loc_7cd9d8
public loc_7cd9ef
public loc_7cda01
public loc_7cda22
public loc_7cda2d
public loc_7cda50
public loc_7cda6f
public loc_7cda9d
public loc_7cdaa2
.text segment byte public use32 'CODE'
_RtAnimInterpolatorAddAnimTime:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
sub esp, 0Ch
push esi
fnstsw ax
and eax, 04100h
jne near ptr loc_7cda9d
mov esi, dword ptr [esp + 014h]
push ebx
push ebp
push edi
mov edx, dword ptr [esi + 014h]
mov ebx, dword ptr [esi]
fld dword ptr [esi + 4]
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [esp + 020h], edx
fcomp dword ptr [esp + 020h]
mov ecx, dword ptr [esi + 02Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], 0
fnstsw ax
test ah, 5
jp short loc_7cd940
fld dword ptr [esp + 024h]
fadd dword ptr [esi + 4]
mov eax, edx
mov dword ptr [esp + 020h], eax
fcomp dword ptr [esp + 020h]
fnstsw ax
and eax, 0100h
jne short loc_7cd940
mov eax, 1
jmp short loc_7cd942
loc_7cd940:
xor eax, eax
loc_7cd942:
fld dword ptr [esp + 024h]
fadd dword ptr [esi + 4]
mov ebp, eax
fcom dword ptr [esp + 010h]
fst dword ptr [esi + 4]
fnstsw ax
and eax, 04100h
jne short loc_7cd9aa
fld dword ptr [esp + 020h]
mov dword ptr [esp + 018h], 1
loc_7cd967:
fxch st(1)
fsub dword ptr [esp + 010h]
fxch st(1)
fld st(1)
fcomp st(1)
fnstsw ax
and eax, 0100h
jne short loc_7cd983
mov eax, 1
jmp short loc_7cd985
loc_7cd983:
xor eax, eax
loc_7cd985:
fld st(1)
fcomp dword ptr [esp + 010h]
or ebp, eax
fnstsw ax
and eax, 04100h
je short loc_7cd967
fstp st(0)
fst dword ptr [esi + 4]
push ebx
push esi
call near ptr _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation
fstp dword ptr [esi + 4]
add esp, 8
jmp short loc_7cd9ac
loc_7cd9aa:
fstp st(0)
loc_7cd9ac:
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_7cd9c3
fld dword ptr [esi + 4]
push ebx
push esi
call near ptr _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation
fstp dword ptr [esi + 4]
add esp, 8
loc_7cd9c3:
mov edi, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx + 010h]
imul edi, dword ptr [esi + 028h]
mov eax, dword ptr [esi + 8]
add edi, ecx
xor ecx, ecx
cmp eax, edi
jae short loc_7cda22
loc_7cd9d8:
mov edx, dword ptr [esi + 8]
mov ebx, dword ptr [edx]
fld dword ptr [ebx + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
and eax, 04100h
je short loc_7cda22
mov edx, dword ptr [esi + 024h]
loc_7cd9ef:
mov eax, edx
imul eax, ecx
inc ecx
cmp ecx, dword ptr [esp + 014h]
lea eax, [eax + esi*1 + 04Ch]
jl short loc_7cda01
xor ecx, ecx
loc_7cda01:
cmp dword ptr [eax + 4], ebx
jne short loc_7cd9ef
mov edx, dword ptr [eax + 4]
mov dword ptr [eax], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [eax + 4], edx
mov eax, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 8]
add edx, eax
mov eax, edx
mov dword ptr [esi + 8], edx
cmp eax, edi
jb short loc_7cd9d8
loc_7cda22:
mov ebx, dword ptr [esp + 014h]
lea edi, [esi + 04Ch]
test ebx, ebx
jle short loc_7cda50
loc_7cda2d:
mov ecx, dword ptr [esi]
mov eax, dword ptr [edi + 4]
fld dword ptr [esi + 4]
mov edx, dword ptr [ecx + 014h]
push edx
push ecx
mov ecx, dword ptr [edi]
fstp dword ptr [esp]
push eax
push ecx
push edi
call dword ptr [esi + 044h]
mov ecx, dword ptr [esi + 024h]
add esp, 014h
add edi, ecx
dec ebx
jne short loc_7cda2d
loc_7cda50:
test ebp, ebp
pop edi
pop ebp
pop ebx
je short loc_7cda6f
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_7cda6f
mov edx, dword ptr [esi + 010h]
push edx
push esi
call eax
add esp, 8
test eax, eax
jne short loc_7cda6f
mov dword ptr [esi + 0Ch], eax
loc_7cda6f:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7cda9d
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_7cda9d
mov ecx, dword ptr [esi + 01Ch]
push ecx
push esi
call eax
add esp, 8
test eax, eax
mov eax, 1
jne short loc_7cdaa2
mov dword ptr [esi + 018h], 0
pop esi
add esp, 0Ch
ret
loc_7cda9d:
mov eax, 1
loc_7cdaa2:
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
