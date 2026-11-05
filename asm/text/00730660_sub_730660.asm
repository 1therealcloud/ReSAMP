.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_7300A0:near
extern unk_c87c60:byte
extern unk_c87c68:byte
public _sub_730660
public loc_730680
public loc_730690
.text segment byte public use32 'CODE'
_sub_730660:
push ebx
mov ebx, dword ptr ds:[unk_c87c60]
push edi
xor edi, edi
test ebx, ebx
je short loc_730690
push esi
mov esi, ebx
imul esi, esi, 01Ch
add esi, offset unk_c87c68
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_730680:
sub esi, 01Ch
mov ecx, esi
call near ptr _sub_7300A0
add edi, eax
dec ebx
jne short loc_730680
pop esi
loc_730690:
mov eax, edi
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
