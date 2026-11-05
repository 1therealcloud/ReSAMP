.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _sub_43FDB0:near
extern unk_96a7e0:byte
public _sub_43FF60
public loc_43ff76
public loc_43ff8d
public loc_43ff92
public loc_43ff9c
.text segment byte public use32 'CODE'
_sub_43FF60:
mov eax, dword ptr ds:[unk_96a7e0]
test eax, eax
push ebx
push esi
push edi
mov edi, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
jne short loc_43ff76
xor edx, edx
jmp short loc_43ff8d
loc_43ff76:
sub eax, dword ptr [edi]
mov ecx, eax
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_43ff8d:
mov eax, dword ptr [edi + 4]
mov cl, 4
loc_43ff92:
dec edx
cmp edx, -1
jne short loc_43ff9c
mov edx, dword ptr [edi + 8]
dec edx
loc_43ff9c:
cmp byte ptr [eax + edx*1], 0
js short loc_43ff92
mov ebx, dword ptr [edi]
mov esi, edx
imul esi, esi, 03Ch
add esi, ebx
je short loc_43ff92
test byte ptr [esi + 030h], cl
je short loc_43ff92
mov ebx, dword ptr [esi + 038h]
test ebx, ebx
je short loc_43ff92
mov ecx, ebx
push ecx
call near ptr _sub_43FDB0
add esp, 4
pop edi
mov dword ptr ds:[unk_96a7e0], esi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
