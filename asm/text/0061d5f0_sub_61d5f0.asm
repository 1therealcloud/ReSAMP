.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern unk_c17824:byte
extern unk_c17828:byte
extern unk_c1782c:byte
extern unk_c17830:byte
extern unk_c17834:byte
extern unk_c17838:byte
extern unk_c1783c:byte
extern unk_c17840:byte
extern unk_c17844:byte
extern unk_c17848:byte
extern unk_c17850:byte
extern unk_c17854:byte
extern unk_c1785c:byte
extern unk_c17884:byte
public sub_61d5f0
public loc_61d619
.text segment byte public use32 'CODE'
sub_61d5f0:
mov eax, dword ptr ds:[unk_c17850]
sub esp, 0Ch
test eax, eax
jne short loc_61d619
mov dword ptr ds:[unk_c17850], offset unk_c17854
mov dword ptr ds:[unk_c1785c], offset unk_c17884
mov word ptr ds:[unk_c17854], 1
loc_61d619:
mov ecx, dword ptr [esp + 010h]
push 0FFh
push 0
push 0
lea eax, [esp + 0Ch]
push eax
push ecx
mov ecx, dword ptr ds:[unk_c1785c]
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
fld dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fchs
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
mov dword ptr ds:[unk_c17848], edx
mov dword ptr [esp + 4], 0
mov ecx, dword ptr [esp + 4]
fst dword ptr [esp + 4]
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
fstp dword ptr [esp + 8]
mov dword ptr ds:[unk_c1783c], eax
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov dword ptr ds:[unk_c17840], ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr ds:[unk_c17844], edx
mov edx, dword ptr [esp + 8]
mov dword ptr ds:[unk_c17824], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr ds:[unk_c17828], ecx
mov dword ptr ds:[unk_c1782c], edx
mov ecx, eax
mov edx, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], edx
mov dword ptr ds:[unk_c17830], eax
mov dword ptr ds:[unk_c17834], ecx
mov dword ptr ds:[unk_c17838], edx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
