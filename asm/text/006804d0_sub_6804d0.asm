.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_67fd30:near
extern unk_8d2f24:byte
extern unk_c18f78:byte
public sub_6804d0
public loc_680562
.text segment byte public use32 'CODE'
sub_6804d0:
sub esp, 018h
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
fsin
mov edx, dword ptr [eax]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ecx + 024h]
mov dword ptr [esp + 4], edx
mov dl, byte ptr [ecx + 036h]
mov dword ptr [esp + 8], eax
and dl, 7
cmp dl, 2
fmul dword ptr ds:[unk_8d2f24]
db 0D8h,06Ch,024h,00h ; fsubr dword ptr [esp]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 024h]
fcos
fmul dword ptr ds:[unk_8d2f24]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_c18f78]
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
je short loc_680562
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push 1
push 0
push 0
lea ecx, [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 030h]
lea edx, [esp + 034h]
push edx
lea eax, [esp + 024h]
push eax
push ecx
call near ptr sub_67fd30
add esp, 020h
test eax, eax
jne short loc_680562
mov al, 1
add esp, 018h
ret 0Ch
loc_680562:
xor al, al
add esp, 018h
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
