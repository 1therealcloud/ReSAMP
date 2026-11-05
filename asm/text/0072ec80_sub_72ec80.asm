.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72e870:near
public sub_72ec80
public loc_72ed0e
public loc_72ed20
public loc_72ed27
public loc_72ed42
public loc_72ed4f
.text segment byte public use32 'CODE'
sub_72ec80:
mov edx, dword ptr [esp + 8]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov esi, ecx
mov ecx, dword ptr [esp + 010h]
lea eax, [ecx + edi*1 + 010h]
lea ebx, [edx - 010h]
cmp eax, ebx
mov dword ptr [ecx], edi
jae near ptr loc_72ed42
mov byte ptr [ecx + 4], 1
mov bx, word ptr [esi + 044h]
mov word ptr [ecx + 6], bx
mov ebx, dword ptr [esi + 040h]
add edi, 010h
add ebx, edi
mov edi, edx
mov dword ptr [esi + 040h], ebx
sub edi, eax
mov dword ptr [eax + 0Ch], ecx
sub edi, 010h
mov dword ptr [eax], edi
mov byte ptr [eax + 4], 0
push eax
mov ecx, esi
mov dword ptr [edx + 0Ch], eax
call near ptr sub_72e870
mov edx, dword ptr [esi + 038h]
test edx, edx
je short loc_72ed0e
mov ecx, dword ptr [eax]
cmp ecx, 0400h
ja short loc_72ed0e
shr ecx, 4
imul ecx, ecx, 03Ch
lea ecx, [ecx + edx*1 - 03Ch]
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax + 010h], edx
mov edx, dword ptr [ecx + 010h]
mov dword ptr [edx + 014h], eax
mov dword ptr [eax + 014h], ecx
mov dword ptr [ecx + 010h], eax
mov eax, dword ptr [ecx + 038h]
pop edi
inc eax
pop esi
mov dword ptr [ecx + 038h], eax
pop ebx
ret 0Ch
loc_72ed0e:
mov esi, dword ptr [esi + 018h]
mov ecx, dword ptr [esi]
mov edx, dword ptr [eax]
cmp ecx, edx
jae short loc_72ed27
mov ecx, edx
jmp short loc_72ed20
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_72ed20:
mov esi, dword ptr [esi + 010h]
cmp dword ptr [esi], ecx
jb short loc_72ed20
loc_72ed27:
mov esi, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
mov dword ptr [eax + 010h], edx
mov ecx, dword ptr [esi + 010h]
mov dword ptr [ecx + 014h], eax
mov dword ptr [eax + 014h], esi
pop edi
mov dword ptr [esi + 010h], eax
pop esi
pop ebx
ret 0Ch
loc_72ed42:
cmp eax, edx
jae short loc_72ed4f
mov eax, edx
sub eax, ecx
sub eax, 010h
mov dword ptr [ecx], eax
loc_72ed4f:
mov dword ptr [edx + 0Ch], ecx
mov eax, dword ptr [ecx]
mov byte ptr [ecx + 4], 1
mov dx, word ptr [esi + 044h]
mov word ptr [ecx + 6], dx
mov ecx, dword ptr [esi + 040h]
add eax, 010h
add ecx, eax
pop edi
mov dword ptr [esi + 040h], ecx
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
