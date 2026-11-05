.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
extern unk_858620:byte
public _ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType
public loc_6d45b3
public loc_6d45cf
public loc_6d45d5
public loc_6d45f1
public loc_6d460a
public loc_6d4623
public loc_6d464d
public loc_6d4668
public loc_6d4678
.text segment byte public use32 'CODE'
_ZN8CVehicle26GetPlaneOrdnanceRateOfFireE13eOrdnanceType:
push ecx
mov eax, dword ptr [ecx + 0594h]
cmp eax, 4
jne short loc_6d45b3
movzx eax, byte ptr [ecx + 09D8h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858620]
jmp short loc_6d45d5
loc_6d45b3:
cmp eax, 3
jne short loc_6d45cf
movzx edx, byte ptr [ecx + 0A10h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858620]
jmp short loc_6d45d5
loc_6d45cf:
fld dword ptr ds:[fOne]
loc_6d45d5:
movsx eax, word ptr [ecx + 022h]
add eax, 0FFFFFE57h
cmp eax, 05Fh
db 077h,06Ah ; ja 0x6d464d
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d4678]
dd offset loc_6d4678
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d4668]
dd offset loc_6d4668
loc_6d45f1:
mov dword ptr [esp + 8], 01F4h
fild dword ptr [esp + 8]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret 4
loc_6d460a:
mov dword ptr [esp + 8], 03E8h
fild dword ptr [esp + 8]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret 4
loc_6d4623:
mov ecx, dword ptr [esp + 8]
dec ecx
neg ecx
sbb ecx, ecx
and ecx, 01F4h
add ecx, 01F4h
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret 4
loc_6d464d:
mov dword ptr [esp + 8], 015Eh
fild dword ptr [esp + 8]
fdiv st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret 4
mov edi, edi
loc_6d4668:
dd offset loc_6d45f1
dd offset loc_6d460a
dd offset loc_6d4623
dd offset loc_6d464d
loc_6d4678:
db 00h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,02h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
