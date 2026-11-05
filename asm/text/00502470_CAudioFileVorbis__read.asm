.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ov_read:near
public _CAudioFileVorbis__read
public loc_502490
public loc_5024ba
.text segment byte public use32 'CODE'
_CAudioFileVorbis__read:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
xor esi, esi
test edi, edi
mov ebx, ecx
mov dword ptr [esp + 010h], 0FFFFFFFFh
jbe short loc_5024ba
mov ebp, dword ptr [esp + 018h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_502490:
lea eax, [esp + 010h]
push eax
mov eax, dword ptr [ebx + 018h]
push 1
push 2
push 0
mov ecx, edi
sub ecx, esi
push ecx
lea edx, [esi + ebp*1]
push edx
push eax
call near ptr ov_read
add esp, 01Ch
test eax, eax
jle short loc_5024ba
add esi, eax
cmp esi, edi
jb short loc_502490
loc_5024ba:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
