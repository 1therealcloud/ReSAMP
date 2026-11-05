.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern sub_785538:near
extern sub_7855e7:near
extern sub_785f11:near
extern sub_788878:near
extern sub_7896c6:near
public sub_78fa8a
public loc_78faac
public loc_78fadf
public loc_78faee
public loc_78faf3
public loc_78fb1b
public loc_78fb22
public loc_78fb36
public loc_78fb3c
public loc_78fb41
public loc_78fb45
public loc_78fb96
public loc_78fbc0
public loc_78fbc6
public loc_78fbd0
public loc_78fbf0
public loc_78fbff
public loc_78fc13
public loc_78fc31
public loc_78fc36
public loc_78fc54
.text segment byte public use32 'CODE'
sub_78fa8a:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
xor ebx, ebx
push edi
mov edi, ecx
test byte ptr [edi + 034h], 8
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 0Ch], ebx
mov dword ptr [ebp - 010h], ebx
je short loc_78faac
xor eax, eax
jmp near ptr loc_78fc54
loc_78faac:
push esi
mov ecx, edi
call near ptr sub_785f11
mov esi, eax
cmp esi, ebx
jl near ptr loc_78fc36
mov ecx, edi
call near ptr sub_7896c6
mov esi, eax
cmp esi, ebx
jl near ptr loc_78fc36
test byte ptr [edi + 093h], 2
je short loc_78fb45
xor eax, eax
cmp dword ptr [edi + 0Ch], ebx
jbe short loc_78faee
loc_78fadf:
mov ecx, dword ptr [edi + 018h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 028h], ebx
cmp eax, dword ptr [edi + 0Ch]
jb short loc_78fadf
loc_78faee:
mov eax, dword ptr [edi + 0Ch]
jmp short loc_78fb41
loc_78faf3:
mov ecx, dword ptr [edi + 018h]
dec eax
mov esi, dword ptr [ecx + eax*4]
mov ecx, esi
mov dword ptr [ebp - 8], eax
call near ptr sub_785538
test eax, eax
jne short loc_78fb3c
mov ebx, dword ptr [esi + 028h]
mov ecx, esi
call near ptr sub_7855e7
test eax, eax
je short loc_78fb1b
inc dword ptr [esi + 028h]
inc ebx
inc ebx
loc_78fb1b:
xor ecx, ecx
cmp dword ptr [esi + 014h], ecx
jbe short loc_78fb3c
loc_78fb22:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [edi + 018h]
mov eax, dword ptr [edx + eax*4]
cmp dword ptr [eax + 028h], ebx
jae short loc_78fb36
mov dword ptr [eax + 028h], ebx
loc_78fb36:
inc ecx
cmp ecx, dword ptr [esi + 014h]
jb short loc_78fb22
loc_78fb3c:
mov eax, dword ptr [ebp - 8]
xor ebx, ebx
loc_78fb41:
cmp eax, ebx
ja short loc_78faf3
loc_78fb45:
mov eax, dword ptr [edi + 0Ch]
shl eax, 2
push eax
mov dword ptr [ebp - 4], ebx
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [ebp - 8], eax
je near ptr loc_78fc31
mov eax, dword ptr [edi + 0Ch]
shl eax, 2
push eax
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [ebp - 0Ch], eax
je near ptr loc_78fc31
mov eax, dword ptr [edi + 0Ch]
shl eax, 2
push eax
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [ebp - 010h], eax
je near ptr loc_78fc31
cmp dword ptr [edi + 0Ch], 0
jbe short loc_78fbc6
loc_78fb96:
mov eax, dword ptr [edi + 018h]
mov esi, dword ptr [eax + ebx*4]
and dword ptr [esi + 024h], 0
or dword ptr [esi + 030h], 0FFFFFFFFh
mov ecx, esi
call near ptr sub_785538
test eax, eax
jne short loc_78fbc0
cmp dword ptr [esi + 01Ch], eax
jne short loc_78fbc0
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 8]
inc dword ptr [ebp - 4]
mov dword ptr [eax + ecx*4], ebx
loc_78fbc0:
inc ebx
cmp ebx, dword ptr [edi + 0Ch]
jb short loc_78fb96
loc_78fbc6:
xor ebx, ebx
cmp dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 014h], ebx
jbe short loc_78fbf0
loc_78fbd0:
lea eax, [ebp - 014h]
push eax
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 8]
push dword ptr [eax + ebx*4]
mov ecx, edi
call near ptr sub_788878
mov esi, eax
test esi, esi
jl short loc_78fc36
inc ebx
cmp ebx, dword ptr [ebp - 4]
jb short loc_78fbd0
loc_78fbf0:
xor edx, edx
cmp dword ptr [edi + 0Ch], edx
jbe short loc_78fc13
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
sub ecx, eax
loc_78fbff:
mov esi, dword ptr [ecx + eax*1]
mov ebx, dword ptr [edi + 018h]
mov esi, dword ptr [ebx + esi*4]
mov dword ptr [eax], esi
inc edx
add eax, 4
cmp edx, dword ptr [edi + 0Ch]
jb short loc_78fbff
loc_78fc13:
mov ecx, dword ptr [edi + 0Ch]
mov edi, dword ptr [edi + 018h]
mov esi, dword ptr [ebp - 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
xor esi, esi
jmp short loc_78fc36
loc_78fc31:
mov esi, 08007000Eh
loc_78fc36:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
add esp, 0Ch
mov eax, esi
pop esi
loc_78fc54:
pop edi
pop ebx
leave
ret
.text ends
end
