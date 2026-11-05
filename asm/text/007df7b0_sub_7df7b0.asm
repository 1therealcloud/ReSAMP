.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e9300:near
public sub_7df7b0
public loc_7df808
public loc_7df81a
public loc_7df856
public loc_7df89d
.text segment byte public use32 'CODE'
sub_7df7b0:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
test eax, eax
mov ebp, edi
je near ptr loc_7df89d
mov ebx, dword ptr [eax + 01Ch]
test ebx, ebx
je near ptr loc_7df89d
mov esi, dword ptr [esp + 018h]
test esi, esi
je near ptr loc_7df89d
cmp dword ptr [ebx + 4], 02Ah
jne near ptr loc_7df89d
mov eax, dword ptr [eax + 030h]
push edi
push esi
push eax
call near ptr sub_7e9300
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
cmp edi, 3
mov dword ptr [ecx + 030h], eax
jae short loc_7df808
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_7df808:
mov eax, dword ptr [ebx + 024h]
add eax, 0FFFFFEFAh
cmp edi, eax
jbe short loc_7df81a
mov ebp, eax
sub edi, ebp
add esi, edi
loc_7df81a:
mov edi, dword ptr [ebx + 030h]
mov ecx, ebp
mov edx, ecx
xor eax, eax
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [ebx + 030h]
mov ecx, dword ptr [ebx + 050h]
mov dword ptr [ebx + 064h], ebp
mov dword ptr [ebx + 054h], ebp
mov al, byte ptr [esi]
mov dword ptr [ebx + 040h], eax
shl eax, cl
xor ecx, ecx
mov cl, byte ptr [esi + 1]
lea esi, [ebp - 3]
xor eax, ecx
mov ecx, dword ptr [ebx + 04Ch]
and eax, ecx
xor edx, edx
mov dword ptr [ebx + 040h], eax
loc_7df856:
mov eax, dword ptr [ebx + 030h]
mov edi, dword ptr [ebx + 040h]
xor ecx, ecx
mov ebp, dword ptr [ebx + 038h]
mov cl, byte ptr [eax + edx*1 + 2]
mov eax, ecx
mov ecx, dword ptr [ebx + 050h]
shl edi, cl
mov ecx, dword ptr [ebx + 04Ch]
xor eax, edi
mov edi, dword ptr [ebx + 02Ch]
and eax, ecx
mov ecx, dword ptr [ebx + 03Ch]
mov dword ptr [ebx + 040h], eax
and edi, edx
mov ax, word ptr [ecx + eax*2]
mov word ptr [ebp + edi*2], ax
mov ecx, dword ptr [ebx + 040h]
mov eax, dword ptr [ebx + 03Ch]
mov word ptr [eax + ecx*2], dx
inc edx
cmp edx, esi
jbe short loc_7df856
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_7df89d:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
