.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCover11m_NumPointsE:byte
extern dummy_698D60:near
extern fZero:byte
public sub_698dd0
public loc_698df6
public loc_698e59
public loc_698e5f
.text segment byte public use32 'CODE'
sub_698dd0:
mov eax, dword ptr [esp + 4]
sub esp, 018h
test eax, eax
je short loc_698e59
mov cl, byte ptr [eax]
test cl, cl
jle short loc_698df6
cmp cl, 3
jg short loc_698df6
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
jne short loc_698df6
mov byte ptr [eax], 0
dec dword ptr ds:[_ZN6CCover11m_NumPointsE]
loc_698df6:
mov cl, byte ptr [eax]
test cl, cl
je short loc_698e59
cmp cl, 3
jne short loc_698e5f
fld dword ptr [esp + 020h]
lea ecx, [esp + 0Ch]
fsub dword ptr [eax + 4]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 024h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 028h]
fsub dword ptr [eax + 0Ch]
movzx eax, byte ptr [eax + 2]
push eax
push ecx
fstp dword ptr [esp + 010h]
call near ptr dummy_698D60
fld dword ptr [esp + 010h]
add esp, 8
fmul dword ptr [eax + 8]
fld dword ptr [esp + 4]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [eax]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_698e5f
loc_698e59:
xor al, al
add esp, 018h
ret
loc_698e5f:
mov al, 1
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
