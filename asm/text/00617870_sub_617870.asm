.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
extern dummy_617470:near
extern g_boneNodeMan:byte
public sub_617870
public loc_617880
public loc_617899
.text segment byte public use32 'CODE'
sub_617870:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
xor edi, edi
test eax, eax
jle short loc_617899
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_617880:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edi*4]
push ecx
mov ecx, offset g_boneNodeMan
call near ptr dummy_617470
mov eax, dword ptr [esi + 0Ch]
inc edi
cmp edi, eax
jl short loc_617880
loc_617899:
mov edx, dword ptr [esi + 010h]
push edx
call near ptr _ZdaPv
add esp, 4
pop edi
mov dword ptr [esi + 010h], 0
pop esi
ret
db 090h
.text ends
end
