.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern sub_784b99:near
public sub_784bf9
public loc_784c18
public loc_784c1f
public loc_784c43
public loc_784c48
public loc_784c97
public loc_784cac
.text segment byte public use32 'CODE'
sub_784bf9:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 01Ch]
cmp dword ptr [ebx + 4], eax
jne near ptr loc_784c97
test eax, eax
je short loc_784c18
add eax, eax
mov dword ptr [ebp - 4], eax
jmp short loc_784c1f
loc_784c18:
mov dword ptr [ebp - 4], 010h
loc_784c1f:
mov eax, dword ptr [ebp - 4]
shl eax, 2
push eax
call near ptr _Znwj
mov edx, eax
test edx, edx
pop ecx
mov dword ptr [ebp - 8], edx
jne short loc_784c48
mov ecx, dword ptr [ebp + 8]
test ecx, ecx
je short loc_784c43
push 1
call near ptr sub_784b99
loc_784c43:
or eax, 0FFFFFFFFh
jmp short loc_784cac
loc_784c48:
mov ecx, dword ptr [ebx + 4]
shl ecx, 2
mov eax, ecx
shr ecx, 2
push esi
mov esi, dword ptr [ebx + 010h]
push edi
mov edi, edx
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 4]
mov esi, dword ptr [ebp - 4]
mov ecx, esi
sub ecx, edi
shl ecx, 2
lea edi, [edx + edi*4]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
push dword ptr [ebx + 010h]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 8]
pop ecx
pop edi
mov dword ptr [ebx + 01Ch], esi
mov dword ptr [ebx + 010h], eax
pop esi
loc_784c97:
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp + 8]
mov dword ptr [ecx + eax*4], edx
mov eax, dword ptr [ebx + 4]
lea ecx, [eax + 1]
mov dword ptr [ebx + 4], ecx
loc_784cac:
pop ebx
leave
ret 4
.text ends
end
