.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups9ms_groupsE:byte
extern unk_c098e0:byte
extern unk_c09928:byte
extern unk_c0afc8:byte
public _ZN10CPedGroups12GetPedsGroupEPK4CPed
public loc_5f7e90
public loc_5f7ea3
public loc_5f7eb5
public loc_5f7ec9
.text segment byte public use32 'CODE'
_ZN10CPedGroups12GetPedsGroupEPK4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
xor eax, eax
mov esi, offset unk_c09928
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5f7e90:
mov cl, byte ptr [eax + unk_c098e0]
test cl, cl
je short loc_5f7eb5
test edi, edi
je short loc_5f7eb5
xor ecx, ecx
lea edx, [esi + 4]
loc_5f7ea3:
cmp dword ptr [edx], edi
je short loc_5f7ec9
inc ecx
add edx, 4
cmp ecx, 7
jl short loc_5f7ea3
cmp dword ptr [esi + 020h], edi
je short loc_5f7ec9
loc_5f7eb5:
add esi, 02D4h
inc eax
cmp esi, offset unk_c0afc8
jl short loc_5f7e90
pop edi
pop esi
xor eax, eax
ret
loc_5f7ec9:
imul eax, eax, 02D4h
pop edi
pop esi
add eax, offset _ZN10CPedGroups9ms_groupsE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
