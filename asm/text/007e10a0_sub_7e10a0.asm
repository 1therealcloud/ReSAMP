.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_883320:byte
public sub_7e10a0
public loc_7e10ab
public loc_7e10c6
public loc_7e11ae
public loc_7e11b2
public loc_7e11d0
.text segment byte public use32 'CODE'
sub_7e10a0:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
jne short loc_7e10ab
xor eax, eax
ret
loc_7e10ab:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [esp + 014h]
cmp esi, 8
not eax
jb near ptr loc_7e11ae
push edi
mov edi, esi
shr edi, 3
loc_7e10c6:
mov edx, eax
xor ebx, ebx
mov bl, byte ptr [ecx]
and edx, 0FFh
xor edx, ebx
mov ebx, eax
shr ebx, 8
mov eax, dword ptr [edx*4 + unk_883320]
sub esi, 8
xor eax, ebx
inc ecx
mov edx, eax
xor ebx, ebx
mov bl, byte ptr [ecx]
and edx, 0FFh
xor edx, ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 1]
mov edx, dword ptr [edx*4 + unk_883320]
shr eax, 8
xor edx, eax
inc ecx
mov eax, edx
and eax, 0FFh
xor eax, ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 1]
mov eax, dword ptr [eax*4 + unk_883320]
shr edx, 8
xor eax, edx
inc ecx
mov edx, eax
and edx, 0FFh
xor edx, ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 1]
mov edx, dword ptr [edx*4 + unk_883320]
shr eax, 8
xor edx, eax
inc ecx
mov eax, edx
and eax, 0FFh
xor eax, ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 1]
mov eax, dword ptr [eax*4 + unk_883320]
shr edx, 8
xor eax, edx
inc ecx
mov edx, eax
and edx, 0FFh
xor edx, ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 1]
mov edx, dword ptr [edx*4 + unk_883320]
shr eax, 8
xor edx, eax
inc ecx
mov eax, edx
and eax, 0FFh
xor eax, ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 1]
mov eax, dword ptr [eax*4 + unk_883320]
shr edx, 8
xor eax, edx
inc ecx
mov edx, eax
and edx, 0FFh
xor edx, ebx
shr eax, 8
mov edx, dword ptr [edx*4 + unk_883320]
xor eax, edx
inc ecx
dec edi
jne near ptr loc_7e10c6
pop edi
loc_7e11ae:
test esi, esi
je short loc_7e11d0
loc_7e11b2:
mov edx, eax
xor ebx, ebx
mov bl, byte ptr [ecx]
and edx, 0FFh
xor edx, ebx
shr eax, 8
mov edx, dword ptr [edx*4 + unk_883320]
xor eax, edx
inc ecx
dec esi
jne short loc_7e11b2
loc_7e11d0:
pop esi
pop ebx
not eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
