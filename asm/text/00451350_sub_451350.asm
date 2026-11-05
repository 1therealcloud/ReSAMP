.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96f854:byte
extern unk_96fa94:byte
extern unk_96fdf4:byte
public sub_451350
public loc_45136c
public loc_45138e
public loc_4513b8
public loc_4513c3
public loc_4513c9
.text segment byte public use32 'CODE'
sub_451350:
movzx edx, word ptr [esp + 8]
mov eax, dword ptr [ecx + edx*4 + 0804h]
test eax, eax
jne short loc_45136c
mov eax, dword ptr [esp + 4]
mov word ptr [eax], 0FFFFh
ret 0Ch
loc_45136c:
push ebx
mov ebx, dword ptr [esp + 010h]
movzx eax, bx
push esi
mov esi, dword ptr [ecx + eax*4 + 0804h]
test esi, esi
jne short loc_45138e
mov eax, dword ptr [esp + 0Ch]
pop esi
mov word ptr [eax], 0FFFFh
pop ebx
ret 0Ch
loc_45138e:
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [edx*4 + unk_96f854]
shr eax, 010h
imul eax, eax, 01Ch
movsx esi, word ptr [eax + esi*1 + 010h]
mov eax, dword ptr [edx*4 + unk_96fa94]
push edi
mov edi, dword ptr [esp + 018h]
xor ecx, ecx
lea eax, [eax + esi*4]
shr edi, 010h
loc_4513b8:
cmp word ptr [eax], bx
jne short loc_4513c3
cmp word ptr [eax + 2], di
je short loc_4513c9
loc_4513c3:
inc ecx
add eax, 4
jmp short loc_4513b8
loc_4513c9:
mov eax, dword ptr [esp + 010h]
add esi, ecx
mov ecx, dword ptr [edx*4 + unk_96fdf4]
mov dx, word ptr [ecx + esi*2]
pop edi
pop esi
mov word ptr [eax], dx
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
