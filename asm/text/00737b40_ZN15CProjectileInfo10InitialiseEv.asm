.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CProjectileInfo15ms_apProjectileE:byte
extern unk_c891ac:byte
extern unk_c8962c:byte
public _ZN15CProjectileInfo10InitialiseEv
public loc_737b60
.text segment byte public use32 'CODE'
_ZN15CProjectileInfo10InitialiseEv:
push edi
mov ecx, 020h
xor eax, eax
mov edi, offset _ZN15CProjectileInfo15ms_apProjectileE
rep stosd
mov edx, offset unk_c891ac
mov ecx, 010h
pop edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_737b60:
mov dword ptr [edx - 4], ecx
mov dword ptr [edx], eax
mov dword ptr [edx + 8], eax
mov byte ptr [edx + 0Ch], al
mov dword ptr [edx + 01Ch], eax
add edx, 024h
cmp edx, offset unk_c8962c
jl short loc_737b60
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
