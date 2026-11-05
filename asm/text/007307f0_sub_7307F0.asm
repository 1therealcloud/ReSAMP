.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_7303B0:near
extern unk_c87e48:byte
extern unk_c87fc8:byte
public _sub_7307F0
public loc_730800
.text segment byte public use32 'CODE'
_sub_7307F0:
push esi
push edi
xor edi, edi
mov esi, offset unk_c87fc8
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_730800:
sub esi, 018h
mov ecx, esi
call near ptr _sub_7303B0
add edi, eax
cmp esi, offset unk_c87e48
jne short loc_730800
mov ecx, offset unk_c87fc8
call near ptr _sub_7303B0
add eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
