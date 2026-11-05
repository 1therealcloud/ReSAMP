.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
public sub_594970
public loc_594988
public loc_5949a0
public loc_5949be
public loc_5949c4
public loc_594a1f
.text segment byte public use32 'CODE'
sub_594970:
sub esp, 0208h
push ebx
push ebp
push esi
xor esi, esi
push edi
mov dword ptr [esp + 010h], esi
lea edi, [ecx + 010h]
mov ebx, 8
loc_594988:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5949c4
movsx edx, byte ptr [ecx + 040Dh]
test edx, edx
jle short loc_5949c4
lea eax, [ecx + 0590h]
nop
loc_5949a0:
movsx ebp, byte ptr [eax]
cmp ebp, dword ptr [esp + 021Ch]
jne short loc_5949be
cmp byte ptr [eax + 1], 0
jne short loc_5949be
mov dword ptr [esp + esi*4 + 018h], eax
mov dword ptr [esp + esi*4 + 0118h], ecx
inc esi
loc_5949be:
add eax, 020h
dec edx
jne short loc_5949a0
loc_5949c4:
add edi, 4
dec ebx
jne short loc_594988
pop edi
mov dword ptr [esp + 0Ch], esi
test esi, esi
pop esi
pop ebp
pop ebx
jle short loc_594a1f
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
db 0DAh,04Ch,024h,00h ; fimul dword ptr [esp]
call near ptr __ftol2
mov ecx, dword ptr [esp + eax*4 + 8]
mov edx, dword ptr [esp + 0210h]
mov eax, dword ptr [esp + eax*4 + 0108h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 0214h]
mov dword ptr [ecx], eax
mov al, 1
add esp, 0208h
ret 0Ch
loc_594a1f:
mov edx, dword ptr [esp + 0210h]
mov eax, dword ptr [esp + 0214h]
mov dword ptr [edx], 0
mov dword ptr [eax], 0
xor al, al
add esp, 0208h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
