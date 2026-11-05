.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_7848a2:near
public sub_784975
public loc_784998
public loc_78499a
public loc_7849a5
public loc_7849e5
public loc_7849f1
public loc_784a04
public loc_784a11
public loc_784a26
public loc_784a34
public loc_784a35
.text segment byte public use32 'CODE'
sub_784975:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
mov esi, ecx
push 060h
mov dword ptr [ebp - 8], esi
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_784998
mov ecx, eax
call near ptr sub_7848a2
mov ebx, eax
jmp short loc_78499a
loc_784998:
xor ebx, ebx
loc_78499a:
test ebx, ebx
jne short loc_7849a5
xor eax, eax
jmp near ptr loc_784a35
loc_7849a5:
push edi
add esi, 010h
push 8
lea edi, [ebx + 010h]
pop ecx
rep movsd
mov esi, dword ptr [ebp - 8]
mov eax, dword ptr [esi + 030h]
mov dword ptr [ebx + 030h], eax
mov eax, dword ptr [esi + 034h]
mov dword ptr [ebx + 034h], eax
mov eax, dword ptr [esi + 038h]
mov dword ptr [ebx + 038h], eax
mov eax, dword ptr [esi + 054h]
mov dword ptr [ebx + 054h], eax
mov eax, dword ptr [esi + 058h]
mov dword ptr [ebx + 058h], eax
mov ecx, dword ptr [esi + 03Ch]
test ecx, ecx
je short loc_7849f1
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 03Ch], eax
jne short loc_7849f1
loc_7849e5:
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
xor eax, eax
jmp short loc_784a34
loc_7849f1:
mov ecx, dword ptr [esi + 040h]
test ecx, ecx
je short loc_784a04
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebx + 040h], eax
je short loc_7849e5
loc_784a04:
and dword ptr [ebp - 8], 0
mov dword ptr [ebp - 4], ebx
sub dword ptr [ebp - 4], esi
lea edi, [esi + 044h]
loc_784a11:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_784a26
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ecx + edi*1], eax
je short loc_7849e5
loc_784a26:
inc dword ptr [ebp - 8]
add edi, 4
cmp dword ptr [ebp - 8], 4
jb short loc_784a11
mov eax, ebx
loc_784a34:
pop edi
loc_784a35:
pop esi
pop ebx
leave
ret
.text ends
end
