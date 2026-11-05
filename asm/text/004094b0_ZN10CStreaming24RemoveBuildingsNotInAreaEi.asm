.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools16ms_pBuildingPoolE:byte
public _ZN10CStreaming24RemoveBuildingsNotInAreaEi
public loc_4094d0
public loc_409507
public loc_40950b
public loc_409520
public loc_409563
public loc_409567
public loc_409580
public loc_4095b7
public loc_4095bb
.text segment byte public use32 'CODE'
_ZN10CStreaming24RemoveBuildingsNotInAreaEi:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_40950b
mov ebx, esi
imul ebx, ebx, 038h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4094d0:
mov eax, dword ptr [edi + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub ebx, 038h
test cl, cl
js short loc_409507
mov ecx, dword ptr [edi]
add ecx, ebx
je short loc_409507
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_409507
mov al, byte ptr [ecx + 02Fh]
movzx edx, al
cmp edx, ebp
je short loc_409507
cmp al, 0Dh
je short loc_409507
mov eax, dword ptr [ecx + 01Ch]
test ah, 021h
jne short loc_409507
mov eax, dword ptr [ecx]
call dword ptr [eax + 020h]
loc_409507:
test esi, esi
jne short loc_4094d0
loc_40950b:
mov edi, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_409567
mov ebx, esi
imul ebx, ebx, 019Ch
loc_409520:
mov ecx, dword ptr [edi + 4]
mov al, byte ptr [esi + ecx*1 - 1]
dec esi
sub ebx, 019Ch
test al, al
js short loc_409563
mov ecx, dword ptr [edi]
add ecx, ebx
je short loc_409563
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_409563
mov al, byte ptr [ecx + 02Fh]
movzx edx, al
cmp edx, ebp
je short loc_409563
cmp al, 0Dh
je short loc_409563
mov eax, dword ptr [ecx + 01Ch]
test ah, 020h
jne short loc_409563
cmp byte ptr [ecx + 013Ch], 1
jne short loc_409563
mov eax, dword ptr [ecx]
call dword ptr [eax + 020h]
loc_409563:
test esi, esi
jne short loc_409520
loc_409567:
mov ebx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_4095bb
mov edi, esi
imul edi, edi, 038h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_409580:
mov ecx, dword ptr [ebx + 4]
mov al, byte ptr [esi + ecx*1 - 1]
dec esi
sub edi, 038h
test al, al
js short loc_4095b7
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_4095b7
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_4095b7
mov al, byte ptr [ecx + 02Fh]
movzx edx, al
cmp edx, ebp
je short loc_4095b7
cmp al, 0Dh
je short loc_4095b7
mov eax, dword ptr [ecx + 01Ch]
test ah, 020h
jne short loc_4095b7
mov eax, dword ptr [ecx]
call dword ptr [eax + 020h]
loc_4095b7:
test esi, esi
jne short loc_409580
loc_4095bb:
pop edi
pop esi
pop ebp
pop ebx
ret
.text ends
end
