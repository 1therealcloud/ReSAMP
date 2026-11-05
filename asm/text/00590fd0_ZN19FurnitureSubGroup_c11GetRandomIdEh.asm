.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c11GetNumItemsEv:near
extern _ZN6List_c13GetItemOffsetEhi:near
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
public _ZN19FurnitureSubGroup_c11GetRandomIdEh
public loc_591028
public loc_591035
public loc_591040
public loc_59104b
public loc_591075
public loc_591084
public loc_59108b
public loc_591094
.text segment byte public use32 'CODE'
_ZN19FurnitureSubGroup_c11GetRandomIdEh:
push ecx
push ebx
mov bl, byte ptr [esp + 0Ch]
movzx eax, bl
cmp eax, -1
push esi
mov esi, ecx
jne short loc_591028
add esi, 0Ch
mov ecx, esi
call near ptr _ZN6List_c11GetNumItemsEv
mov dword ptr [esp + 8], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fild dword ptr [esp + 8]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
push eax
push 1
mov ecx, esi
call near ptr _ZN6List_c13GetItemOffsetEhi
movsx eax, word ptr [eax + 0Ah]
pop esi
pop ebx
pop ecx
ret 4
loc_591028:
mov eax, dword ptr [esi + 0Ch]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 010h], ecx
je short loc_59104b
loc_591035:
cmp bl, byte ptr [eax + 0Eh]
jb short loc_591040
cmp bl, byte ptr [eax + 0Fh]
ja short loc_591040
inc ecx
loc_591040:
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_591035
mov dword ptr [esp + 010h], ecx
loc_59104b:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov ecx, dword ptr [esi + 0Ch]
xor edx, edx
test ecx, ecx
je short loc_59108b
loc_591075:
cmp bl, byte ptr [ecx + 0Eh]
jb short loc_591084
cmp bl, byte ptr [ecx + 0Fh]
ja short loc_591084
cmp edx, eax
je short loc_591094
inc edx
loc_591084:
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_591075
loc_59108b:
pop esi
or eax, 0FFFFFFFFh
pop ebx
pop ecx
ret 4
loc_591094:
movsx eax, word ptr [ecx + 0Ah]
pop esi
pop ebx
pop ecx
ret 4
db 090h,090h
.text ends
end
