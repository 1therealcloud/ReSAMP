.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rwMatrixIdentityError:near
extern __rwMatrixNormalError:near
extern __rwMatrixOrthogonalError:near
extern unk_c979bc:byte
public _RwMatrixOptimize
public loc_7f17fb
public loc_7f1818
public loc_7f181a
public loc_7f1834
public loc_7f1836
public loc_7f1858
public loc_7f185a
public loc_7f1865
public loc_7f1867
public loc_7f186f
public loc_7f1871
public loc_7f1884
.text segment byte public use32 'CODE'
_RwMatrixOptimize:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
test edi, edi
jne short loc_7f17fb
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c979bc]
lea edi, [ecx + eax*1 + 0Ch]
loc_7f17fb:
mov esi, dword ptr [esp + 014h]
push esi
call near ptr __rwMatrixNormalError
fcomp dword ptr [edi]
add esp, 4
fnstsw ax
test ah, 041h
jp short loc_7f1818
mov ebx, 1
jmp short loc_7f181a
loc_7f1818:
xor ebx, ebx
loc_7f181a:
push esi
call near ptr __rwMatrixOrthogonalError
fcomp dword ptr [edi + 4]
add esp, 4
fnstsw ax
test ah, 041h
jp short loc_7f1834
mov ebp, 1
jmp short loc_7f1836
loc_7f1834:
xor ebp, ebp
loc_7f1836:
test ebx, ebx
je short loc_7f1858
test ebp, ebp
je short loc_7f1858
push esi
call near ptr __rwMatrixIdentityError
fcomp dword ptr [edi + 8]
add esp, 4
fnstsw ax
test ah, 041h
jp short loc_7f1858
mov ecx, 1
jmp short loc_7f185a
loc_7f1858:
xor ecx, ecx
loc_7f185a:
mov eax, dword ptr [esi + 0Ch]
test ebx, ebx
je short loc_7f1865
or al, 1
jmp short loc_7f1867
loc_7f1865:
and al, 0FEh
loc_7f1867:
test ebp, ebp
je short loc_7f186f
or al, 2
jmp short loc_7f1871
loc_7f186f:
and al, 0FDh
loc_7f1871:
test ecx, ecx
je short loc_7f1884
or eax, 020000h
pop edi
mov dword ptr [esi + 0Ch], eax
mov eax, esi
pop esi
pop ebp
pop ebx
ret
loc_7f1884:
and eax, 0FFFDFFFFh
pop edi
mov dword ptr [esi + 0Ch], eax
mov eax, esi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
