.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_7835c3:near
public sub_783674
public loc_78368f
public loc_783691
public loc_783699
public loc_7836bb
public loc_7836bd
.text segment byte public use32 'CODE'
sub_783674:
push ebx
push ebp
push 038h
mov ebx, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_78368f
mov ecx, eax
call near ptr sub_7835c3
mov ebp, eax
jmp short loc_783691
loc_78368f:
xor ebp, ebp
loc_783691:
test ebp, ebp
jne short loc_783699
xor eax, eax
jmp short loc_7836bd
loc_783699:
push esi
push edi
push 8
pop ecx
lea esi, [ebx + 010h]
lea edi, [ebp + 010h]
rep movsd
mov eax, dword ptr [ebx + 030h]
mov dword ptr [ebp + 030h], eax
mov ebx, dword ptr [ebx + 030h]
test ebx, ebx
pop edi
pop esi
je short loc_7836bb
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax + 4]
loc_7836bb:
mov eax, ebp
loc_7836bd:
pop ebp
pop ebx
ret
.text ends
end
