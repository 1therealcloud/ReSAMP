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
public __set_osfhnd
public loc_833c7c
public loc_833c81
public loc_833c84
public loc_833c8a
public loc_833c94
public loc_833caa
.text segment byte public use32 'CODE'
__set_osfhnd:
mov ecx, dword ptr [esp + 4]
cmp ecx, dword ptr ds:[unk_c9c2fc]
push esi
push edi
jae short loc_833c94
mov eax, ecx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ecx
and eax, 01Fh
lea esi, [eax + eax*8]
mov eax, dword ptr [edi]
shl esi, 2
cmp dword ptr [esi + eax*1], -1
jne short loc_833c94
cmp dword ptr ds:[unk_8e2eb4], 1
push ebx
mov ebx, dword ptr [esp + 014h]
jne short loc_833c8a
sub ecx, 0
je short loc_833c81
dec ecx
je short loc_833c7c
dec ecx
jne short loc_833c8a
push ebx
push -0Ch
jmp short loc_833c84
loc_833c7c:
push ebx
push -0Bh
jmp short loc_833c84
loc_833c81:
push ebx
push -0Ah
loc_833c84:
call dword ptr ds:[__imp__SetStdHandle@8]
loc_833c8a:
mov eax, dword ptr [edi]
mov dword ptr [esi + eax*1], ebx
xor eax, eax
pop ebx
jmp short loc_833caa
loc_833c94:
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
and dword ptr [eax], 0
or eax, 0FFFFFFFFh
loc_833caa:
pop edi
pop esi
ret
.text ends
end
