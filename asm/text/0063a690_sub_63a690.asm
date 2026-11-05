.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_63a690
public loc_63a725
public loc_63a729
.text segment byte public use32 'CODE'
sub_63a690:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_63a725
mov eax, dword ptr [esi]
call dword ptr [eax + 8]
test eax, eax
je short loc_63a725
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 8]
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 02C0h
je short loc_63a729
cmp eax, 0322h
je short loc_63a729
cmp eax, 0323h
je short loc_63a729
cmp eax, 0324h
je short loc_63a729
cmp eax, 0CBh
je short loc_63a729
cmp eax, 0331h
je short loc_63a729
cmp eax, 0334h
je short loc_63a729
cmp eax, 0330h
je short loc_63a729
cmp eax, 02CBh
je short loc_63a729
cmp eax, 02CFh
je short loc_63a729
cmp eax, 0327h
je short loc_63a729
cmp eax, 0325h
je short loc_63a729
cmp eax, 0328h
je short loc_63a729
cmp eax, 0321h
je short loc_63a729
cmp eax, 032Ch
je short loc_63a729
cmp eax, 032Bh
je short loc_63a729
loc_63a725:
xor eax, eax
pop esi
ret
loc_63a729:
mov eax, dword ptr [esi + 0Ch]
pop esi
ret
db 090h,090h
.text ends
end
