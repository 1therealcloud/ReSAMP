.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __errno:near
extern __imp__SetStdHandle@8:byte
extern unk_8e2eb4:byte
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __free_osfhnd
public loc_833cfb
public loc_833d00
public loc_833d03
public loc_833d09
public loc_833d13
public loc_833d29
.text segment byte public use32 'CODE'
__free_osfhnd:
mov ecx, dword ptr [esp + 4]
cmp ecx, dword ptr ds:[unk_c9c2fc]
push esi
push edi
jae short loc_833d13
mov eax, ecx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ecx
and eax, 01Fh
lea esi, [eax + eax*8]
mov eax, dword ptr [edi]
shl esi, 2
add eax, esi
test byte ptr [eax + 4], 1
je short loc_833d13
cmp dword ptr [eax], -1
je short loc_833d13
cmp dword ptr ds:[unk_8e2eb4], 1
jne short loc_833d09
xor eax, eax
sub ecx, eax
je short loc_833d00
dec ecx
je short loc_833cfb
dec ecx
jne short loc_833d09
push eax
push -0Ch
jmp short loc_833d03
loc_833cfb:
push eax
push -0Bh
jmp short loc_833d03
loc_833d00:
push eax
push -0Ah
loc_833d03:
call dword ptr ds:[__imp__SetStdHandle@8]
loc_833d09:
mov eax, dword ptr [edi]
or dword ptr [esi + eax*1], 0FFFFFFFFh
xor eax, eax
jmp short loc_833d29
loc_833d13:
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
and dword ptr [eax], 0
or eax, 0FFFFFFFFh
loc_833d29:
pop edi
pop esi
ret
.text ends
end
