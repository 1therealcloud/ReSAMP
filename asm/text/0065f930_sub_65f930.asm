.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_86f9c4:byte
extern unk_86f9c8:byte
extern unk_86f9cc:byte
extern unk_86f9d0:byte
extern unk_c18cf4:byte
extern unk_c18cf8:byte
extern unk_c18cfc:byte
extern unk_c18d00:byte
extern unk_c18d04:byte
extern unk_c18d08:byte
public sub_65f930
public loc_65f953
public loc_65f971
public loc_65f98f
public loc_65f9b3
public loc_65f9d7
public loc_65f9f0
public loc_65fa09
public loc_65fa32
public loc_65fa4a
public loc_65fa4d
public loc_65fa78
public loc_65fa7a
public loc_65fa9c
.text segment byte public use32 'CODE'
sub_65f930:
mov eax, dword ptr ds:[unk_c18d08]
test al, 1
jne short loc_65f953
fld dword ptr ds:[unk_86f9d0]
or eax, 1
fmul dword ptr ds:[unk_86f9d0]
mov dword ptr ds:[unk_c18d08], eax
fstp dword ptr ds:[unk_c18d04]
loc_65f953:
test al, 2
jne short loc_65f971
fld dword ptr ds:[unk_86f9cc]
or eax, 2
fmul dword ptr ds:[unk_86f9cc]
mov dword ptr ds:[unk_c18d08], eax
fstp dword ptr ds:[unk_c18d00]
loc_65f971:
test al, 4
jne short loc_65f98f
fld dword ptr ds:[unk_86f9c8]
or eax, 4
fmul dword ptr ds:[unk_86f9c8]
mov dword ptr ds:[unk_c18d08], eax
fstp dword ptr ds:[unk_c18cfc]
loc_65f98f:
test al, 8
jne short loc_65f9b3
fld dword ptr ds:[unk_86f9c8]
or eax, 8
fsub dword ptr ds:[unk_86f9cc]
mov dword ptr ds:[unk_c18d08], eax
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18cf8]
loc_65f9b3:
test al, 010h
jne short loc_65f9d7
fld dword ptr ds:[unk_86f9cc]
or eax, 010h
fsub dword ptr ds:[unk_86f9d0]
mov dword ptr ds:[unk_c18d08], eax
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c18cf4]
loc_65f9d7:
fld dword ptr [ecx + 050h]
fcomp dword ptr ds:[unk_c18d04]
fnstsw ax
test ah, 5
jp short loc_65f9f0
mov dword ptr [ecx + 040h], 0
jmp short loc_65fa4d
loc_65f9f0:
fld dword ptr [ecx + 050h]
fcomp dword ptr ds:[unk_c18cfc]
fnstsw ax
test ah, 041h
jne short loc_65fa09
mov dword ptr [ecx + 040h], 03F800000h
jmp short loc_65fa4d
loc_65fa09:
fld dword ptr [ecx + 050h]
fcomp dword ptr ds:[unk_c18d00]
fld dword ptr [ecx + 050h]
fsqrt
fnstsw ax
test ah, 5
jp short loc_65fa32
fsub dword ptr ds:[unk_86f9d0]
fmul dword ptr ds:[unk_c18cf4]
fmul dword ptr ds:[unk_858b8c]
jmp short loc_65fa4a
loc_65fa32:
fsub dword ptr ds:[unk_86f9cc]
fmul dword ptr ds:[unk_c18cf8]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b8c]
loc_65fa4a:
fstp dword ptr [ecx + 040h]
loc_65fa4d:
fld dword ptr [ecx + 040h]
mov al, byte ptr [ecx + 01Ch]
test al, al
fsqrt
fmul dword ptr ds:[unk_858b3c]
fst dword ptr [ecx + 040h]
jne short loc_65fa78
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne short loc_65fa7a
mov dword ptr [ecx + 040h], 040000000h
jmp short loc_65fa7a
loc_65fa78:
fstp st(0)
loc_65fa7a:
fld dword ptr [ecx + 040h]
fsub dword ptr [ecx + 03Ch]
fcomp dword ptr ds:[unk_86f9c4]
fnstsw ax
test ah, 041h
jne short loc_65fa9c
fld dword ptr ds:[unk_86f9c4]
fadd dword ptr [ecx + 03Ch]
fstp dword ptr [ecx + 03Ch]
ret 4
loc_65fa9c:
mov eax, dword ptr [ecx + 040h]
mov dword ptr [ecx + 03Ch], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
