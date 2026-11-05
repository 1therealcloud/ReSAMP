.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_784bb5:near
extern sub_789901:near
public sub_78cb70
public loc_78cb86
public loc_78cb95
public loc_78cb9c
public loc_78cbab
public loc_78cbb7
public loc_78cbcf
public loc_78cbe4
public loc_78cc03
public loc_78cc09
public loc_78cc10
public loc_78cc25
public loc_78cc44
public loc_78cc4a
public loc_78cc59
public loc_78cc65
public loc_78cc86
public loc_78cc8c
public loc_78cc96
public loc_78ccb5
public loc_78ccb7
public loc_78ccc7
public loc_78cccb
public loc_78ccd1
public loc_78cce3
public loc_78ccf1
public loc_78cd03
public loc_78cd0a
public loc_78cd10
public loc_78cd33
.text segment byte public use32 'CODE'
sub_78cb70:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
xor ebx, ebx
mov esi, ecx
xor eax, eax
cmp dword ptr [esi + 4], ebx
push edi
mov dword ptr [ebp - 8], ebx
jbe short loc_78cb95
loc_78cb86:
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 028h], ebx
cmp eax, dword ptr [esi + 4]
jb short loc_78cb86
loc_78cb95:
xor eax, eax
cmp dword ptr [esi + 8], ebx
jbe short loc_78cbab
loc_78cb9c:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 038h], ebx
cmp eax, dword ptr [esi + 8]
jb short loc_78cb9c
loc_78cbab:
cmp dword ptr [esi + 0Ch], ebx
mov dword ptr [ebp - 4], ebx
jbe near ptr loc_78cc59
loc_78cbb7:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*4]
cmp dword ptr [ecx], ebx
je near ptr loc_78cc4a
xor edi, edi
cmp dword ptr [ecx + 4], ebx
jbe short loc_78cc09
loc_78cbcf:
mov eax, dword ptr [ecx + 8]
mov eax, dword ptr [eax + edi*4]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + eax*4]
inc dword ptr [eax + 038h]
cmp dword ptr [eax + 4], -1
je short loc_78cc03
loc_78cbe4:
mov edx, dword ptr [eax]
mov ebx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + edx*4]
inc dword ptr [edx + 028h]
mov eax, dword ptr [eax + 4]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + eax*4]
inc dword ptr [eax + 038h]
cmp dword ptr [eax + 4], -1
jne short loc_78cbe4
xor ebx, ebx
loc_78cc03:
inc edi
cmp edi, dword ptr [ecx + 4]
jb short loc_78cbcf
loc_78cc09:
xor edi, edi
cmp dword ptr [ecx + 0Ch], ebx
jbe short loc_78cc4a
loc_78cc10:
mov eax, dword ptr [ecx + 010h]
mov eax, dword ptr [eax + edi*4]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + eax*4]
inc dword ptr [eax + 038h]
cmp dword ptr [eax + 4], -1
je short loc_78cc44
loc_78cc25:
mov edx, dword ptr [eax]
mov ebx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx + edx*4]
inc dword ptr [edx + 028h]
mov eax, dword ptr [eax + 4]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + eax*4]
inc dword ptr [eax + 038h]
cmp dword ptr [eax + 4], -1
jne short loc_78cc25
xor ebx, ebx
loc_78cc44:
inc edi
cmp edi, dword ptr [ecx + 0Ch]
jb short loc_78cc10
loc_78cc4a:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_78cbb7
loc_78cc59:
xor edx, edx
cmp dword ptr [esi + 4], ebx
mov edi, 0200h
jbe short loc_78cc8c
loc_78cc65:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edx*4]
mov eax, dword ptr [ecx + 4]
db 085h,0C7h ; test edi, eax
je short loc_78cc86
cmp dword ptr [ecx + 028h], ebx
jne short loc_78cc86
and eax, 0FFFFFDFFh
mov dword ptr [ecx + 4], eax
mov dword ptr [ebp - 8], 1
loc_78cc86:
inc edx
cmp edx, dword ptr [esi + 4]
jb short loc_78cc65
loc_78cc8c:
xor edx, edx
cmp dword ptr [esi + 8], ebx
mov dword ptr [ebp - 4], ebx
jbe short loc_78ccd1
loc_78cc96:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
cmp dword ptr [eax + 4], -1
jne short loc_78ccb7
mov ecx, dword ptr [eax]
mov ebx, dword ptr [esi + 010h]
mov ecx, dword ptr [ebx + ecx*4]
test dword ptr [ecx + 4], edi
je short loc_78ccb5
mov ecx, dword ptr [ecx + 028h]
add dword ptr [eax + 038h], ecx
loc_78ccb5:
xor ebx, ebx
loc_78ccb7:
cmp dword ptr [eax + 038h], ebx
je short loc_78ccc7
mov ecx, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
mov dword ptr [eax + 01Ch], ecx
jmp short loc_78cccb
loc_78ccc7:
or dword ptr [eax + 01Ch], 0FFFFFFFFh
loc_78cccb:
inc edx
cmp edx, dword ptr [esi + 8]
jb short loc_78cc96
loc_78ccd1:
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 8]
jne short loc_78cce3
xor eax, eax
cmp dword ptr [ebp - 8], ebx
sete al
jmp short loc_78cd33
loc_78cce3:
mov ecx, esi
call near ptr sub_789901
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_78cd10
loc_78ccf1:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + edi*4]
cmp dword ptr [ecx + 038h], 0
je short loc_78cd03
mov dword ptr [eax + ebx*4], ecx
inc ebx
jmp short loc_78cd0a
loc_78cd03:
push 1
call near ptr sub_784bb5
loc_78cd0a:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_78ccf1
loc_78cd10:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 014h]
sub ecx, ebx
shl ecx, 2
lea edi, [edx + ebx*4]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov dword ptr [esi + 8], ebx
xor eax, eax
loc_78cd33:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
