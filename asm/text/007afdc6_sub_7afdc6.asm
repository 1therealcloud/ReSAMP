.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _ZdlPv:near
extern _Znwj:near
public sub_7afdc6
public loc_7afde2
public loc_7afded
public loc_7afdf3
public loc_7afe06
public loc_7afe4d
public loc_7afe79
public loc_7afe8c
public loc_7afe92
public loc_7afea7
public loc_7afeae
public loc_7afebc
public loc_7afec1
public loc_7afedb
public loc_7afee1
public loc_7afef9
public loc_7aff1c
public loc_7aff2f
public loc_7aff87
public loc_7aff96
public loc_7aff98
public loc_7affaa
.text segment byte public use32 'CODE'
sub_7afdc6:
push ebp
mov ebp, esp
push ecx
and dword ptr [ebp - 4], 0
push ebx
push esi
xor eax, eax
xor edx, edx
cmp dword ptr [ebp + 018h], eax
push edi
mov esi, ecx
jbe short loc_7afdf3
mov ecx, dword ptr [esi + 0E4h]
loc_7afde2:
mov edi, dword ptr [ebp + 014h]
cmp ecx, dword ptr [edi + eax*4]
jne short loc_7afded
xor edx, edx
inc edx
loc_7afded:
inc eax
cmp eax, dword ptr [ebp + 018h]
jb short loc_7afde2
loc_7afdf3:
mov eax, dword ptr [esi + 0E0h]
cmp eax, dword ptr [ebp + 8]
jbe short loc_7afe06
test edx, edx
je near ptr loc_7afef9
loc_7afe06:
or eax, 0FFFFFFFFh
lea edi, [esi + 0D0h]
stosd
stosd
stosd
stosd
mov eax, dword ptr [esi + 070h]
shl eax, 2
push eax
call near ptr _Znwj
mov edx, eax
test edx, edx
pop ecx
mov dword ptr [ebp - 4], edx
je near ptr loc_7affaa
mov ecx, dword ptr [esi + 070h]
shl ecx, 2
mov ebx, ecx
shr ecx, 2
or eax, 0FFFFFFFFh
mov edi, edx
rep stosd
mov ecx, ebx
and ecx, 3
rep stosb
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_7afe92
loc_7afe4d:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [esi + 060h]
cmp ecx, dword ptr [eax]
jne short loc_7afe8c
cmp dword ptr [eax + 4], -1
jne short loc_7afe8c
mov ecx, dword ptr [eax + 8]
cmp ecx, dword ptr [esi + 070h]
jae short loc_7afe8c
mov ebx, dword ptr [ebp + 8]
cmp dword ptr [eax + 02Ch], ebx
jae short loc_7afe79
cmp dword ptr [eax + 03Ch], ebx
jb short loc_7afe79
and dword ptr [edx + ecx*4], 0
loc_7afe79:
mov ecx, dword ptr [eax + 02Ch]
cmp ecx, ebx
jb short loc_7afe8c
mov eax, dword ptr [eax + 8]
lea eax, [edx + eax*4]
cmp ecx, dword ptr [eax]
jae short loc_7afe8c
mov dword ptr [eax], ecx
loc_7afe8c:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_7afe4d
loc_7afe92:
mov edi, dword ptr [esi + 070h]
xor eax, eax
cmp edi, eax
mov dword ptr [esi + 0E4h], eax
mov dword ptr [esi + 0E0h], eax
jbe short loc_7afee1
loc_7afea7:
xor ecx, ecx
cmp dword ptr [ebp + 018h], ecx
jbe short loc_7afec1
loc_7afeae:
mov ebx, dword ptr [ebp + 014h]
cmp eax, dword ptr [ebx + ecx*4]
je short loc_7afebc
inc ecx
cmp ecx, dword ptr [ebp + 018h]
jb short loc_7afeae
loc_7afebc:
cmp ecx, dword ptr [ebp + 018h]
jb short loc_7afedb
loc_7afec1:
mov ecx, dword ptr [esi + 0E0h]
cmp ecx, dword ptr [edx + eax*4]
jae short loc_7afedb
mov dword ptr [esi + 0E4h], eax
mov ecx, dword ptr [edx + eax*4]
mov dword ptr [esi + 0E0h], ecx
loc_7afedb:
inc eax
cmp eax, dword ptr [esi + 070h]
jb short loc_7afea7
loc_7afee1:
mov eax, dword ptr [ebp + 8]
cmp dword ptr [esi + 0E0h], eax
ja short loc_7afef9
or dword ptr [esi + 0E0h], 0FFFFFFFFh
mov dword ptr [esi + 0E4h], edi
loc_7afef9:
mov edi, dword ptr [ebp + 010h]
dec edi
neg edi
sbb edi, edi
and dword ptr [ebp + 018h], 0
and edi, 0FFFFFFFDh
add edi, 3
cmp dword ptr [ebp + 010h], 0
jbe near ptr loc_7aff96
lea ebx, [esi + edi*4 + 0D0h]
loc_7aff1c:
mov eax, dword ptr [ebx]
cmp eax, -1
je short loc_7aff2f
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [eax + 034h], ecx
loc_7aff2f:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push edi
push dword ptr [esi + 0E4h]
mov ecx, esi
push dword ptr [esi + 060h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebx], eax
je short loc_7affaa
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp + 8]
and dword ptr [eax + 020h], 0
and dword ptr [eax + 01Ch], 0
mov dword ptr [eax + 02Ch], ecx
mov edx, dword ptr [esi + 0E0h]
mov dword ptr [eax + 034h], edx
mov dword ptr [eax + 038h], ecx
mov dword ptr [eax + 03Ch], ecx
mov dword ptr [eax + 040h], 1
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_7aff87
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ebp + 018h]
mov dword ptr [eax + edx*4], ecx
loc_7aff87:
inc edi
add ebx, 4
inc dword ptr [ebp + 018h]
mov eax, dword ptr [ebp + 018h]
cmp eax, dword ptr [ebp + 010h]
jb short loc_7aff1c
loc_7aff96:
xor esi, esi
loc_7aff98:
push dword ptr [ebp - 4]
call near ptr _ZdlPv
pop ecx
pop edi
mov eax, esi
pop esi
pop ebx
leave
ret 014h
loc_7affaa:
mov esi, 08007000Eh
jmp short loc_7aff98
.text ends
end
