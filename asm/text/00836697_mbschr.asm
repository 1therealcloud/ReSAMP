.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern strchr:near
extern sub_83312f:near
extern unk_c9c084:byte
public __mbschr
public loc_8366af
public loc_8366bb
public loc_8366c2
public loc_8366e8
public loc_8366f0
public loc_8366f1
public loc_8366fa
public loc_83670a
public loc_83670e
.text segment byte public use32 'CODE'
__mbschr:
push ebp
mov ebp, esp
call near ptr __getptd
mov eax, dword ptr [eax + 060h]
cmp eax, dword ptr ds:[unk_c9c084]
je short loc_8366af
call near ptr sub_83312f
loc_8366af:
cmp dword ptr [eax + 8], 0
jne short loc_8366bb
pop ebp
jmp near ptr strchr
loc_8366bb:
mov ecx, dword ptr [ebp + 8]
push ebx
push esi
jmp short loc_8366f1
loc_8366c2:
movzx esi, dl
test byte ptr [esi + eax*1 + 01Dh], 4
je short loc_8366e8
inc ecx
mov bl, byte ptr [ecx]
test bl, bl
je short loc_83670e
movzx edx, dx
movzx esi, bl
shl edx, 8
or edx, esi
cmp dword ptr [ebp + 0Ch], edx
jne short loc_8366f0
lea eax, [ecx - 1]
jmp short loc_83670a
loc_8366e8:
movzx esi, dx
cmp dword ptr [ebp + 0Ch], esi
je short loc_8366fa
loc_8366f0:
inc ecx
loc_8366f1:
movzx dx, byte ptr [ecx]
test dx, dx
jne short loc_8366c2
loc_8366fa:
mov eax, dword ptr [ebp + 0Ch]
movzx edx, dx
sub eax, edx
neg eax
sbb eax, eax
not eax
and eax, ecx
loc_83670a:
pop esi
pop ebx
pop ebp
ret
loc_83670e:
xor eax, eax
jmp short loc_83670a
.text ends
end
