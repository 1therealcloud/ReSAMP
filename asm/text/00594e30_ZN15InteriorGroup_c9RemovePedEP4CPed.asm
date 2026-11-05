.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation9RemovePedEP4CPed:near
public _ZN15InteriorGroup_c9RemovePedEP4CPed
public loc_594e40
public loc_594e4a
public loc_594e58
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c9RemovePedEP4CPed:
mov edx, dword ptr [esp + 4]
push esi
push edi
mov edi, ecx
xor esi, esi
lea ecx, [edi + 038h]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_594e40:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_594e4a
cmp eax, edx
je short loc_594e58
loc_594e4a:
inc esi
add ecx, 4
cmp esi, 010h
jl short loc_594e40
pop edi
pop esi
ret 4
loc_594e58:
push edx
call near ptr _ZN11CPopulation9RemovePedEP4CPed
mov dword ptr [edi + esi*4 + 038h], 0
mov al, byte ptr [edi + 036h]
add esp, 4
dec al
mov byte ptr [edi + 036h], al
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
