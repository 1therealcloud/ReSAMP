.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784a3a:near
public sub_784ad1
public loc_784aec
public loc_784aee
public loc_784b31
public loc_784b35
public loc_784b37
.text segment byte public use32 'CODE'
sub_784ad1:
push esi
push edi
push 02Ch
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_784aec
mov ecx, eax
call near ptr sub_784a3a
mov esi, eax
jmp short loc_784aee
loc_784aec:
xor esi, esi
loc_784aee:
test esi, esi
je short loc_784b31
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [edi + 014h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [edi + 018h]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [edi + 01Ch]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [edi + 020h]
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [edi + 024h]
mov dword ptr [esi + 024h], eax
mov ecx, dword ptr [edi + 028h]
test ecx, ecx
je short loc_784b35
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 028h], eax
jne short loc_784b35
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_784b31:
xor eax, eax
jmp short loc_784b37
loc_784b35:
mov eax, esi
loc_784b37:
pop edi
pop esi
ret
.text ends
end
