.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __chkstk:near
extern _atof:near
extern _isdigit:near
extern _tolower:near
public ?LexFloat@CTokenize@D3DXShader@@IAEIPBDPAN@Z
public loc_76e767
public loc_76e793
public loc_76e7a1
public loc_76e7a7
public loc_76e7c0
public loc_76e7d6
public loc_76e7e5
public loc_76e7ea
public loc_76e813
public loc_76e822
public loc_76e829
public loc_76e859
public loc_76e868
public loc_76e86d
public loc_76e8b1
public loc_76e8b8
public loc_76e8ba
.text segment byte public use32 'CODE'
?LexFloat@CTokenize@D3DXShader@@IAEIPBDPAN@Z:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
mov edi, ecx
cmp ebx, dword ptr [edi + 4]
jae short loc_76e767
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_76e7a1
loc_76e767:
lea eax, [ebx + 1]
cmp eax, dword ptr [edi + 4]
jae near ptr loc_76e8b8
cmp byte ptr [ebx], 02Eh
jne near ptr loc_76e8b8
movsx eax, byte ptr [eax]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je near ptr loc_76e8b8
add ebx, 2
jmp short loc_76e7e5
loc_76e793:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76e7a7
loc_76e7a1:
inc ebx
cmp ebx, dword ptr [edi + 4]
jb short loc_76e793
loc_76e7a7:
mov eax, dword ptr [edi + 4]
cmp ebx, eax
jae near ptr loc_76e8b8
cmp byte ptr [ebx], 02Eh
jne near ptr loc_76e8b8
inc ebx
cmp ebx, eax
jae short loc_76e7ea
loc_76e7c0:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76e7ea
inc ebx
cmp ebx, dword ptr [edi + 4]
jb short loc_76e7c0
jmp short loc_76e7ea
loc_76e7d6:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76e7ea
inc ebx
loc_76e7e5:
cmp ebx, dword ptr [edi + 4]
jb short loc_76e7d6
loc_76e7ea:
lea esi, [ebx + 1]
cmp esi, dword ptr [edi + 4]
jae short loc_76e829
movsx eax, byte ptr [ebx]
push eax
call near ptr _tolower
cmp eax, 065h
pop ecx
jne short loc_76e829
movsx eax, byte ptr [esi]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76e829
inc ebx
inc ebx
jmp short loc_76e822
loc_76e813:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76e86d
inc ebx
loc_76e822:
cmp ebx, dword ptr [edi + 4]
jb short loc_76e813
jmp short loc_76e86d
loc_76e829:
lea eax, [ebx + 2]
cmp eax, dword ptr [edi + 4]
jae short loc_76e86d
movsx eax, byte ptr [ebx]
push eax
call near ptr _tolower
cmp eax, 065h
pop ecx
jne short loc_76e86d
cmp byte ptr [esi], 02Dh
jne short loc_76e86d
movsx eax, byte ptr [ebx + 2]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76e86d
add ebx, 3
jmp short loc_76e868
loc_76e859:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76e86d
inc ebx
loc_76e868:
cmp ebx, dword ptr [edi + 4]
jb short loc_76e859
loc_76e86d:
cmp dword ptr [ebp + 0Ch], 0
je short loc_76e8b1
mov esi, dword ptr [ebp + 8]
mov edi, ebx
sub edi, esi
lea eax, [edi + 1]
add eax, 3
and eax, 0FFFFFFFCh
mov dword ptr [ebp - 4], edi
call near ptr __chkstk
mov ecx, edi
mov edx, ecx
mov eax, esp
shr ecx, 2
mov edi, eax
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, edx
and byte ptr [eax + ecx*1], 0
push eax
call near ptr _atof
mov eax, dword ptr [ebp + 0Ch]
pop ecx
fstp qword ptr [eax]
loc_76e8b1:
mov eax, ebx
sub eax, dword ptr [ebp + 8]
jmp short loc_76e8ba
loc_76e8b8:
xor eax, eax
loc_76e8ba:
lea esp, [ebp - 010h]
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
