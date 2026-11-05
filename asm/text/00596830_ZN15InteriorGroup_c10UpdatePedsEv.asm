.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15InteriorGroup_c16UpdateOfficePedsEv:near
extern _ZN15InteriorGroup_c9RemovePedEP4CPed:near
extern _ZN4CPed14IsPointerValidEv:near
extern unk_bb3dc2:byte
public _ZN15InteriorGroup_c10UpdatePedsEv
public loc_596850
public loc_596869
public loc_59686f
public loc_59688a
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c10UpdatePedsEv:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 030h]
test eax, eax
je short loc_59688a
mov al, byte ptr ds:[unk_bb3dc2]
test al, al
je short loc_59688a
push ebx
push esi
lea esi, [edi + 078h]
mov ebx, 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_596850:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_59686f
call near ptr _ZN4CPed14IsPointerValidEv
test al, al
je short loc_596869
mov eax, dword ptr [esi]
push eax
mov ecx, edi
call near ptr _ZN15InteriorGroup_c9RemovePedEP4CPed
loc_596869:
mov dword ptr [esi], 0
loc_59686f:
add esi, 4
dec ebx
jne short loc_596850
mov al, byte ptr [edi + 0Eh]
test al, al
pop esi
pop ebx
je short loc_59688a
cmp al, 2
jne short loc_59688a
mov ecx, edi
pop edi
jmp near ptr _ZN15InteriorGroup_c16UpdateOfficePedsEv
loc_59688a:
pop edi
ret
db 090h,090h,090h,090h
.text ends
end
