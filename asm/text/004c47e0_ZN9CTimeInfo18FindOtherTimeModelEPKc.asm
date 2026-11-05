.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern SubStr_:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern a_nt:byte
extern strncpy:near
extern strstr:near
public _ZN9CTimeInfo18FindOtherTimeModelEPKc
public loc_4c47f1
public loc_4c481a
public loc_4c4837
public loc_4c4860
public loc_4c487b
public loc_4c4884
public loc_4c489a
.text segment byte public use32 'CODE'
_ZN9CTimeInfo18FindOtherTimeModelEPKc:
mov eax, dword ptr [esp + 4]
sub esp, 018h
push ebp
lea edx, [esp + 4]
push edi
mov ebp, ecx
sub edx, eax
loc_4c47f1:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_4c47f1
lea eax, [esp + 8]
push offset a_nt
push eax
call near ptr strstr
add esp, 8
test eax, eax
je short loc_4c481a
push 4
push offset SubStr_
jmp short loc_4c4837
loc_4c481a:
lea ecx, [esp + 8]
push offset SubStr_
push ecx
call near ptr strstr
add esp, 8
test eax, eax
je short loc_4c489a
push 4
push offset a_nt
loc_4c4837:
push eax
call near ptr strncpy
add esp, 0Ch
push ebx
lea edx, [esp + 0Ch]
push esi
push edx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
mov ebx, eax
mov eax, dword ptr [esp + 02Ch]
xor edi, edi
jmp short loc_4c4860
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4c4860:
mov esi, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test esi, esi
je short loc_4c487b
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 014h]
test eax, eax
je short loc_4c487b
cmp dword ptr [esi + 4], ebx
je short loc_4c4884
loc_4c487b:
inc edi
cmp edi, 04E20h
jl short loc_4c4860
loc_4c4884:
cmp edi, 04E20h
pop esi
pop ebx
je short loc_4c489a
mov word ptr [ebp + 2], di
pop edi
pop ebp
add esp, 018h
ret 4
loc_4c489a:
pop edi
xor eax, eax
pop ebp
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
