.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public sub_600600
public loc_600610
public loc_600620
public loc_600630
public loc_600695
public loc_60069b
.text segment byte public use32 'CODE'
sub_600600:
push ebx
push esi
push edi
mov edi, ecx
xor esi, esi
lea edx, [edi + 030h]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_600610:
cmp dword ptr [edi + esi*4], -1
jne near ptr loc_60069b
xor eax, eax
lea ecx, [edi + esi*4 + 018h]
loc_600620:
cmp byte ptr [ecx + eax*1], 0
ja short loc_60069b
inc eax
cmp eax, 4
jl short loc_600620
xor eax, eax
mov edi, edi
loc_600630:
cmp byte ptr [edx + eax*1], 0
jne short loc_60069b
inc eax
cmp eax, 2
jl short loc_600630
cmp esi, -1
je short loc_600695
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 014h]
mov dword ptr [edi + esi*4], eax
fld dword ptr [ebx]
call near ptr __ftol2
mov byte ptr [edi + esi*4 + 018h], al
fld dword ptr [ebx + 4]
call near ptr __ftol2
mov byte ptr [edi + esi*4 + 019h], al
fld dword ptr [ebx + 8]
call near ptr __ftol2
mov byte ptr [edi + esi*4 + 01Ah], al
fld dword ptr [ebx + 0Ch]
call near ptr __ftol2
mov byte ptr [edi + esi*4 + 01Bh], al
mov eax, dword ptr [esp + 018h]
cmp dword ptr [eax], 0
setne cl
mov byte ptr [edi + esi*2 + 030h], cl
mov ecx, dword ptr [eax + 4]
test ecx, ecx
setne dl
mov byte ptr [edi + esi*2 + 031h], dl
loc_600695:
pop edi
pop esi
pop ebx
ret 0Ch
loc_60069b:
inc esi
add edx, 2
cmp esi, 6
jl near ptr loc_600610
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
