.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_67fd30:near
extern unk_8d2f24:byte
extern unk_c18f78:byte
public sub_680570
.text segment byte public use32 'CODE'
sub_680570:
sub esp, 018h
fld dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
fsin
mov ecx, dword ptr [eax]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
push 0
mov dword ptr [esp + 0Ch], edx
push 1
push 0
mov dword ptr [esp + 018h], eax
lea edx, [esp + 034h]
push edx
mov edx, dword ptr [esp + 030h]
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 024h]
push ecx
push edx
fmul dword ptr ds:[unk_8d2f24]
fsubr dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 044h]
fcos
fmul dword ptr ds:[unk_8d2f24]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
fld dword ptr ds:[unk_c18f78]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
call near ptr sub_67fd30
neg eax
sbb al, al
inc al
add esp, 038h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
