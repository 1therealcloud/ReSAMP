.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorAddAnimTime:near
extern _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation:near
extern fZero:byte
public _RtAnimInterpolatorSubAnimTime
public loc_7cd795
public loc_7cd797
public loc_7cd7bd
public loc_7cd804
public loc_7cd812
public loc_7cd820
public loc_7cd82f
public loc_7cd847
public loc_7cd86b
public loc_7cd873
public loc_7cd890
public loc_7cd8bc
public loc_7cd8c1
.text segment byte public use32 'CODE'
_RtAnimInterpolatorSubAnimTime:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 4], 0
fld dword ptr [esi + 4]
fcomp dword ptr [esi + 014h]
fnstsw ax
and eax, 04100h
jne short loc_7cd795
fld dword ptr [esi + 4]
fsub dword ptr [esp + 010h]
fcomp dword ptr [esi + 014h]
fnstsw ax
test ah, 041h
jp short loc_7cd795
mov eax, 1
jmp short loc_7cd797
loc_7cd795:
xor eax, eax
loc_7cd797:
fld dword ptr [esi + 4]
fsub dword ptr [esp + 010h]
mov ecx, dword ptr [esi]
push ebp
mov ebp, eax
fst dword ptr [esi + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7cd812
mov eax, dword ptr [ecx + 0Ch]
fld dword ptr [esi + 4]
mov dword ptr [esp + 014h], eax
loc_7cd7bd:
fadd dword ptr [esp + 014h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_7cd7bd
fst dword ptr [esp + 014h]
fstp dword ptr [esi + 4]
push ecx
push esi
call near ptr _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation
mov ecx, dword ptr [esp + 01Ch]
push ecx
push esi
call near ptr _RtAnimInterpolatorAddAnimTime
fld dword ptr [esi + 4]
fcomp dword ptr [esi + 014h]
add esp, 010h
fnstsw ax
test ah, 5
jp short loc_7cd804
mov eax, 1
or ebp, eax
mov dword ptr [esp + 8], eax
jmp short loc_7cd873
loc_7cd804:
xor eax, eax
mov dword ptr [esp + 8], 1
or ebp, eax
jmp short loc_7cd873
loc_7cd812:
mov eax, dword ptr [esi + 02Ch]
push edi
test eax, eax
lea edi, [esi + 04Ch]
je short loc_7cd86b
push ebx
mov ebx, eax
loc_7cd820:
mov edx, dword ptr [edi]
fld dword ptr [esi + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jp short loc_7cd847
loc_7cd82f:
mov eax, dword ptr [edi]
mov ecx, eax
mov dword ptr [edi + 4], eax
mov eax, dword ptr [ecx]
mov dword ptr [edi], eax
fld dword ptr [esi + 4]
fcomp dword ptr [eax + 4]
fnstsw ax
test ah, 5
jnp short loc_7cd82f
loc_7cd847:
mov edx, dword ptr [esi]
fld dword ptr [esi + 4]
mov eax, dword ptr [edx + 014h]
mov edx, dword ptr [edi]
push eax
push ecx
mov ecx, dword ptr [edi + 4]
fstp dword ptr [esp]
push ecx
push edx
push edi
call dword ptr [esi + 044h]
mov ecx, dword ptr [esi + 024h]
add esp, 014h
add edi, ecx
dec ebx
jne short loc_7cd820
pop ebx
loc_7cd86b:
mov dword ptr [esi + 8], 0
pop edi
loc_7cd873:
test ebp, ebp
pop ebp
je short loc_7cd890
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_7cd890
mov ecx, dword ptr [esi + 010h]
push ecx
push esi
call eax
add esp, 8
test eax, eax
jne short loc_7cd890
mov dword ptr [esi + 0Ch], eax
loc_7cd890:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7cd8bc
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_7cd8bc
mov edx, dword ptr [esi + 01Ch]
push edx
push esi
call eax
add esp, 8
test eax, eax
mov eax, 1
jne short loc_7cd8c1
mov dword ptr [esi + 018h], 0
pop esi
pop ecx
ret
loc_7cd8bc:
mov eax, 1
loc_7cd8c1:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
