.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeDoubleLinkdlEPv:near
extern _ZN18CPtrNodeSingleLinkdlEPv:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern __ftol2:near
extern _floor:near
extern sub_533610:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b48:byte
extern unk_858b4c:byte
extern unk_859a90:byte
extern unk_859a94:byte
extern unk_b7d0bc:byte
extern unk_b992bc:byte
extern unk_b992c0:byte
public _ZN7CEntity6RemoveEv
public loc_534b32
public loc_534b36
public loc_534b4f
public loc_534b68
public loc_534b81
public loc_534c08
public loc_534c10
public loc_534c20
public loc_534c33
public loc_534c3e
public loc_534c48
public loc_534c51
public loc_534c5b
public loc_534c79
public loc_534d10
public loc_534d20
public loc_534d3d
public loc_534d51
public loc_534d65
public loc_534d7c
public loc_534d97
public loc_534db2
public loc_534dcd
public loc_534de1
public loc_534df5
public loc_534e01
public loc_534e10
public loc_534e1d
public loc_534e26
public loc_534e33
public loc_534e40
public loc_534e49
public loc_534e5e
public loc_534e67
public loc_534e70
.text segment byte public use32 'CODE'
_ZN7CEntity6RemoveEv:
sub esp, 030h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
lea ecx, [esp + 030h]
push ecx
mov ecx, esi
mov dword ptr [esp + 01Ch], esi
call dword ptr [eax + 024h]
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[unk_859a90]
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 024h], eax
fnstsw ax
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [esp + 03Ch]
test ah, 5
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 02Ch], edx
jp short loc_534b32
fld dword ptr ds:[unk_859a90]
jmp short loc_534b36
loc_534b32:
fld dword ptr [esp + 020h]
loc_534b36:
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 1
jne short loc_534b4f
mov dword ptr [esp + 028h], 0453B7000h
loc_534b4f:
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[unk_859a90]
fnstsw ax
test ah, 5
jp short loc_534b68
mov dword ptr [esp + 02Ch], 0C53B8000h
loc_534b68:
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
jne short loc_534b81
mov dword ptr [esp + 024h], 0453B7000h
loc_534b81:
mov eax, dword ptr [esi + 01Ch]
test ah, 1
je near ptr loc_534c79
fmul dword ptr ds:[unk_858b4c]
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b4c]
mov ebp, eax
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858b4c]
mov ebx, eax
mov dword ptr [esp + 01Ch], ebx
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b4c]
mov esi, eax
fadd dword ptr ds:[unk_858b48]
call near ptr __ftol2
cmp eax, esi
db 0Fh,08Fh,078h,02h,00h,00h ; jg 0x534e67
mov ecx, eax
imul ecx, ecx, 01Eh
add ecx, ebp
sub esi, eax
lea edi, [ecx*4 + _ZN6CWorld15ms_aLodPtrListsE]
inc esi
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], esi
loc_534c08:
cmp ebp, ebx
jg short loc_534c5b
sub ebx, ebp
inc ebx
nop
loc_534c10:
mov edx, dword ptr [edi]
mov eax, edx
xor ecx, ecx
test eax, eax
je short loc_534c51
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_534c20:
mov esi, dword ptr [esp + 018h]
cmp dword ptr [eax], esi
je short loc_534c33
mov ecx, eax
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_534c20
jmp short loc_534c51
loc_534c33:
cmp edx, eax
jne short loc_534c3e
mov edx, dword ptr [eax + 4]
mov dword ptr [edi], edx
jmp short loc_534c48
loc_534c3e:
test ecx, ecx
je short loc_534c48
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_534c48:
push eax
call near ptr _ZN18CPtrNodeSingleLinkdlEPv
add esp, 4
loc_534c51:
add edi, 4
dec ebx
jne short loc_534c10
mov ebx, dword ptr [esp + 01Ch]
loc_534c5b:
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add edi, 078h
dec eax
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], eax
jne short loc_534c08
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_534c79:
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b38]
mov esi, eax
mov dword ptr [esp + 024h], esi
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b38]
mov edi, eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b38]
mov dword ptr [esp + 01Ch], eax
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp edi, eax
mov dword ptr [esp + 010h], eax
db 0Fh,08Fh,060h,01h,00h,00h ; jg 0x534e67
mov ebx, dword ptr [esp + 01Ch]
jmp short loc_534d10
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_534d10:
cmp esi, dword ptr [esp + 014h]
db 0Fh,08Fh,044h,01h,00h,00h ; jg 0x534e5e
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_534d20:
mov ebp, dword ptr [esp + 018h]
xor eax, eax
mov al, byte ptr [ebp + 036h]
and eax, 7
dec eax
cmp eax, 4
db 0Fh,087h,0CBh,00h,00h,00h ; ja 0x534e01
db 0FFh,024h,085h,070h,04Eh,053h,00h ; jmp dword ptr [eax*4 + 0x534e70]
loc_534d3d:
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
cmp ecx, 077h
jl short loc_534d51
mov ecx, 077h
loc_534d51:
xor eax, eax
test edi, edi
setle al
dec eax
and eax, edi
cmp eax, 077h
jl short loc_534d65
mov eax, 077h
loc_534d65:
imul eax, eax, 078h
add eax, ecx
push ebp
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
call near ptr sub_533610
jmp near ptr loc_534e49
loc_534d7c:
mov eax, edi
and eax, 0Fh
mov ecx, esi
shl eax, 4
and ecx, 0Fh
add eax, ecx
lea ebx, [eax + eax*2]
lea ebx, [ebx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
jmp short loc_534e01
loc_534d97:
mov eax, edi
and eax, 0Fh
mov edx, esi
shl eax, 4
and edx, 0Fh
add eax, edx
lea ebx, [eax + eax*2]
lea ebx, [ebx*4 + unk_b992bc]
jmp short loc_534e01
loc_534db2:
mov eax, edi
and eax, 0Fh
mov ecx, esi
shl eax, 4
and ecx, 0Fh
add eax, ecx
lea ebx, [eax + eax*2]
lea ebx, [ebx*4 + unk_b992c0]
jmp short loc_534e01
loc_534dcd:
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
cmp ecx, 077h
jl short loc_534de1
mov ecx, 077h
loc_534de1:
xor eax, eax
test edi, edi
setle al
dec eax
and eax, edi
cmp eax, 077h
jl short loc_534df5
mov eax, 077h
loc_534df5:
imul eax, eax, 078h
add eax, ecx
lea ebx, [eax*8 + unk_b7d0bc]
loc_534e01:
mov ecx, dword ptr [ebx]
mov eax, ecx
test eax, eax
je short loc_534e49
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_534e10:
cmp dword ptr [eax], ebp
je short loc_534e1d
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_534e10
jmp short loc_534e49
loc_534e1d:
cmp ecx, eax
jne short loc_534e26
mov edx, dword ptr [eax + 4]
mov dword ptr [ebx], edx
loc_534e26:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_534e33
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_534e33:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_534e40
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
loc_534e40:
push eax
call near ptr _ZN18CPtrNodeDoubleLinkdlEPv
add esp, 4
loc_534e49:
mov eax, dword ptr [esp + 014h]
inc esi
cmp esi, eax
db 0Fh,08Eh,0CAh,0FEh,0FFh,0FFh ; jle 0x534d20
mov esi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 010h]
loc_534e5e:
inc edi
cmp edi, eax
db 0Fh,08Eh,0A9h,0FEh,0FFh,0FFh ; jle 0x534d10
loc_534e67:
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
db 090h
loc_534e70:
dd offset loc_534d3d
db 07Ch,04Dh,053h,00h,097h,04Dh,053h,00h,0B2h,04Dh,053h,00h,0CDh,04Dh,053h,00h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
