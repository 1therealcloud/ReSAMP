.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _sub_43FDB0:near
extern unk_96a7e0:byte
public _sub_43FEF0
public loc_43ff06
public loc_43ff1d
public loc_43ff23
public loc_43ff2a
.text segment byte public use32 'CODE'
_sub_43FEF0:
mov eax, dword ptr ds:[unk_96a7e0]
test eax, eax
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
jne short loc_43ff06
xor edx, edx
jmp short loc_43ff1d
loc_43ff06:
sub eax, dword ptr [edi]
mov ecx, eax
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_43ff1d:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [edi + 4]
loc_43ff23:
inc edx
cmp edx, ecx
jne short loc_43ff2a
xor edx, edx
loc_43ff2a:
test byte ptr [eax + edx*1], 080h
jne short loc_43ff23
mov ebp, dword ptr [edi]
mov esi, edx
imul esi, esi, 03Ch
add esi, ebp
je short loc_43ff23
test byte ptr [esi + 030h], 4
je short loc_43ff23
mov ebp, dword ptr [esi + 038h]
test ebp, ebp
je short loc_43ff23
mov ecx, ebp
push ecx
call near ptr _sub_43FDB0
add esp, 4
pop edi
mov dword ptr ds:[unk_96a7e0], esi
pop esi
pop ebp
ret
db 090h,090h,090h
.text ends
end
