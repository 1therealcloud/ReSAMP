.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c20Office_PlaceDeskQuadEiiii:near
public _ZN10Interior_c20Office_FurnishCenterEv
public loc_599aa7
public loc_599ab2
public loc_599acf
public loc_599add
.text segment byte public use32 'CODE'
_ZN10Interior_c20Office_FurnishCenterEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 014h]
movzx ecx, byte ptr [eax + 2]
movzx esi, byte ptr [eax + 3]
sub ecx, 6
mov eax, 02AAAAAABh
imul ecx
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ebx, edx
sub esi, 6
mov eax, 02AAAAAABh
imul esi
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 010h], edx
lea edx, [ebx + ebx*2]
shl edx, 1
mov eax, ecx
sub eax, edx
cdq
sub eax, edx
mov ebp, eax
mov eax, dword ptr [esp + 010h]
lea eax, [eax + eax*2]
shl eax, 1
mov edx, eax
mov eax, esi
sub eax, edx
cdq
sub eax, edx
sar eax, 1
sar ebp, 1
test ecx, ecx
mov dword ptr [esp + 018h], eax
jle short loc_599add
test esi, esi
jle short loc_599add
test ebx, ebx
jle short loc_599add
add ebp, 6
mov dword ptr [esp + 014h], ebx
loc_599aa7:
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
jle short loc_599acf
lea esi, [eax + 6]
loc_599ab2:
movsx eax, byte ptr [edi + 0791h]
push eax
push esi
push ebp
push -1
mov ecx, edi
call near ptr _ZN10Interior_c20Office_PlaceDeskQuadEiiii
add esi, 6
dec ebx
jne short loc_599ab2
mov eax, dword ptr [esp + 018h]
loc_599acf:
mov ecx, dword ptr [esp + 014h]
add ebp, 6
dec ecx
mov dword ptr [esp + 014h], ecx
jne short loc_599aa7
loc_599add:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
