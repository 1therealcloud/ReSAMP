.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7c3b40:near
extern sub_7c4120:near
extern sub_7c4220:near
extern unk_881c58:byte
extern unk_881c68:byte
extern unk_881c78:byte
extern unk_881c80:byte
extern unk_881c88:byte
extern unk_881c90:byte
extern unk_881cb0:byte
extern unk_881cc8:byte
extern unk_881d10:byte
extern unk_882930:byte
public sub_7bc2c0
public loc_7bc39c
public loc_7bc3bd
public loc_7bc436
public loc_7bc656
public loc_7bc6fb
public loc_7bc7dd
public loc_7bcaae
public loc_7bcb53
public loc_7bcc2e
.text segment byte public use32 'CODE'
sub_7bc2c0:
push ebp
mov ebp, esp
sub esp, 0A0h
and esp, 0FFFFFFF8h
mov edx, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 018h]
movq mm0, qword ptr [edx]
movq mm1, qword ptr [edx + 8]
movq mm2, mm0
movq mm3, mm1
movq qword ptr [esp], mm0
movq qword ptr [esp + 8], mm1
movq mm4, qword ptr [ecx]
movq mm5, qword ptr [ecx + 8]
movq qword ptr [esp + 010h], mm4
pfadd mm0, mm4
movq qword ptr [esp + 018h], mm5
pfadd mm1, mm5
pfsub mm2, mm4
pfmul mm0, mm0
pfsub mm3, mm5
pfmul mm1, mm1
mov edx, dword ptr [ebp + 01Ch]
pfmul mm2, mm2
pfmul mm3, mm3
pfadd mm0, mm1
pfadd mm2, mm3
movq mm6, qword ptr [edx]
movq mm7, qword ptr [edx + 8]
movq qword ptr [esp + 020h], mm6
movq qword ptr [esp + 028h], mm7
movq mm1, mm4
movq mm3, mm5
pfadd mm4, mm6
pfadd mm5, mm7
pfsub mm1, mm6
pfsub mm3, mm7
pfmul mm4, mm4
pfmul mm5, mm5
pfmul mm1, mm1
pfmul mm3, mm3
pfadd mm4, mm5
pfadd mm1, mm3
pfacc mm0, mm4
pfacc mm2, mm1
pfcmpgt mm2, mm0
packsswb mm2, mm2
movd eax, mm2
test eax, 1
movq mm0, qword ptr ds:[unk_881c68]
je short loc_7bc39c
mov edx, dword ptr [ebp + 014h]
movq mm1, mm0
movq mm2, mm0
pxor mm1, qword ptr [edx]
pxor mm2, qword ptr [edx + 8]
movq qword ptr [esp], mm1
movq qword ptr [esp + 8], mm2
loc_7bc39c:
test eax, 010000h
je short loc_7bc3bd
mov ecx, dword ptr [ebp + 01Ch]
movq mm1, mm0
movq mm2, mm0
pxor mm1, qword ptr [ecx]
pxor mm2, qword ptr [ecx + 8]
movq qword ptr [esp + 020h], mm1
movq qword ptr [esp + 028h], mm2
loc_7bc3bd:
mov ecx, dword ptr [ebp + 020h]
movq mm6, qword ptr [esp + 020h]
movq mm7, qword ptr [esp + 028h]
movq mm1, qword ptr [ecx]
movq mm4, qword ptr [ecx + 8]
movq mm3, mm6
movq mm5, mm7
pfadd mm6, mm1
movq qword ptr [esp + 030h], mm1
pfadd mm7, mm4
movq qword ptr [esp + 038h], mm4
pfsub mm3, mm1
pfsub mm5, mm4
pfmul mm6, mm6
pfmul mm7, mm7
pfmul mm3, mm3
pfmul mm5, mm5
pfadd mm6, mm7
pfadd mm3, mm5
pfacc mm6, mm6
pfacc mm3, mm3
pfcmpgt mm3, mm6
movd eax, mm3
test eax, 1
je short loc_7bc436
mov edx, dword ptr [ebp + 020h]
movq mm2, mm0
pxor mm0, qword ptr [edx]
pxor mm2, qword ptr [edx + 8]
movq qword ptr [esp + 030h], mm0
movq qword ptr [esp + 038h], mm2
loc_7bc436:
movq mm0, qword ptr [esp + 010h]
movq mm1, mm0
movq mm2, qword ptr [esp + 018h]
movq mm3, mm2
pfmul mm0, mm0
pfmul mm2, mm2
pfadd mm0, mm2
pfacc mm0, mm0
movq mm5, mm0
pfrcp mm4, mm0
pfcmpgt mm5, qword ptr ds:[unk_881cb0]
pxor mm1, qword ptr ds:[unk_881d10]
pxor mm3, qword ptr ds:[unk_881c58]
pfrcpit1 mm0, mm4
pand mm1, mm5
pand mm3, mm5
pfrcpit2 mm0, mm4
pfmul mm1, mm0
pfmul mm3, mm0
movq qword ptr [esp + 040h], mm1
movq qword ptr [esp + 048h], mm3
movq mm2, qword ptr [esp]
movq mm3, qword ptr [esp + 8]
movq mm4, mm2
movq mm5, mm3
movq mm0, qword ptr [esp + 040h]
punpckhdq mm4, mm2
punpckhdq mm5, mm3
movq mm1, qword ptr [esp + 048h]
punpckldq mm4, mm2
punpckldq mm5, mm3
movq mm6, mm4
movq mm7, mm5
pfmul mm2, mm1
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
pxor mm2, qword ptr ds:[unk_881c58]
pfmul mm5, mm0
pfmul mm4, mm1
pfadd mm2, mm3
movq mm3, qword ptr [esp]
pfsub mm4, mm5
movq mm5, qword ptr [esp + 8]
pfmul mm7, mm1
pxor mm6, qword ptr ds:[unk_881c58]
pfacc mm4, mm2
pfmul mm6, mm0
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
movq qword ptr [esp + 080h], mm4
pfmul mm5, mm1
pfadd mm6, mm7
pfsub mm5, mm3
pfacc mm6, mm5
movq qword ptr [esp + 088h], mm6
movq mm2, qword ptr [esp + 020h]
movq mm3, qword ptr [esp + 028h]
movq mm4, mm2
movq mm5, mm3
movq mm0, qword ptr [esp + 040h]
punpckhdq mm4, mm2
punpckhdq mm5, mm3
movq mm1, qword ptr [esp + 048h]
punpckldq mm4, mm2
punpckldq mm5, mm3
movq mm6, mm4
movq mm7, mm5
pfmul mm2, mm1
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
pxor mm2, qword ptr ds:[unk_881c58]
pfmul mm5, mm0
pfmul mm4, mm1
pfadd mm2, mm3
movq mm3, qword ptr [esp + 020h]
pfsub mm4, mm5
movq mm5, qword ptr [esp + 028h]
pfmul mm7, mm1
pxor mm6, qword ptr ds:[unk_881c58]
pfacc mm4, mm2
pfmul mm6, mm0
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
movq qword ptr [esp + 090h], mm4
pfmul mm5, mm1
pfadd mm6, mm7
pfsub mm5, mm3
pfacc mm6, mm5
movq qword ptr [esp + 098h], mm6
sub esp, 0Ch
movq mm1, qword ptr [esp + 08Ch]
movq mm2, qword ptr [esp + 094h]
movq mm3, mm2
punpckhdq mm3, mm3
movq mm0, mm3
pfcmpge mm3, qword ptr ds:[unk_881cc8]
movd ecx, mm3
test ecx, ecx
jne short loc_7bc656
call near ptr sub_7c3b40
movd dword ptr [esp], mm0
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], ebx
call near ptr sub_7c4220
movq mm3, mm0
mov esi, dword ptr [esp + 4]
pand mm3, qword ptr ds:[unk_881c80]
mov ebx, dword ptr [esp + 8]
pfcmpge mm3, qword ptr ds:[unk_881c88]
movd ecx, mm3
movq mm1, qword ptr [esp + 08Ch]
movq mm2, qword ptr [esp + 094h]
test ecx, ecx
je short loc_7bc656
movd mm3, dword ptr [esp]
pfrcp mm4, mm0
punpckldq mm3, mm3
pfrcpit1 mm0, mm4
pfrcpit2 mm0, mm4
pfmul mm3, mm0
pfmul mm1, mm3
pfmul mm2, mm3
loc_7bc656:
pand mm2, qword ptr ds:[unk_881c90]
movq qword ptr [esp + 05Ch], mm1
movq qword ptr [esp + 064h], mm2
add esp, 0Ch
sub esp, 0Ch
movq mm1, qword ptr [esp + 09Ch]
movq mm2, qword ptr [esp + 0A4h]
movq mm3, mm2
punpckhdq mm3, mm3
movq mm0, mm3
pfcmpge mm3, qword ptr ds:[unk_881cc8]
movd ecx, mm3
test ecx, ecx
jne short loc_7bc6fb
call near ptr sub_7c3b40
movd dword ptr [esp], mm0
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], ebx
call near ptr sub_7c4220
movq mm3, mm0
mov esi, dword ptr [esp + 4]
pand mm3, qword ptr ds:[unk_881c80]
mov ebx, dword ptr [esp + 8]
pfcmpge mm3, qword ptr ds:[unk_881c88]
movd ecx, mm3
movq mm1, qword ptr [esp + 09Ch]
movq mm2, qword ptr [esp + 0A4h]
test ecx, ecx
je short loc_7bc6fb
movd mm3, dword ptr [esp]
pfrcp mm4, mm0
punpckldq mm3, mm3
pfrcpit1 mm0, mm4
pfrcpit2 mm0, mm4
pfmul mm3, mm0
pfmul mm1, mm3
pfmul mm2, mm3
loc_7bc6fb:
pand mm2, qword ptr ds:[unk_881c90]
movq qword ptr [esp + 06Ch], mm1
movq qword ptr [esp + 074h], mm2
add esp, 0Ch
movq mm0, qword ptr [esp + 050h]
movq mm1, qword ptr [esp + 058h]
pfadd mm0, qword ptr [esp + 060h]
pfadd mm1, qword ptr [esp + 068h]
pfmul mm0, qword ptr ds:[unk_882930]
pfmul mm1, qword ptr ds:[unk_882930]
movq qword ptr [esp + 080h], mm0
movq qword ptr [esp + 088h], mm1
movq mm7, qword ptr ds:[unk_881c88]
sub esp, 0Ch
movq mm0, qword ptr [esp + 08Ch]
movd mm1, dword ptr [esp + 094h]
pfmul mm0, mm0
pfmul mm1, mm1
pfadd mm0, mm1
pfacc mm0, mm0
pfrsqrt mm1, mm0
movq mm2, mm1
pfmul mm1, mm1
mov dword ptr [esp + 4], esi
pfrsqit1 mm1, mm0
mov dword ptr [esp + 8], ebx
pfrcpit2 mm1, mm2
movd dword ptr [esp], mm1
pfmul mm0, mm1
call near ptr sub_7c4120
movq mm1, mm0
pand mm0, qword ptr ds:[unk_881c78]
pfcmpge mm0, qword ptr ds:[unk_881c88]
punpckhdq mm0, mm0
movd ecx, mm0
movq mm2, qword ptr [esp + 08Ch]
movq mm0, mm1
punpckhdq mm1, mm1
test ecx, 1
pfmul mm1, qword ptr [esp]
movd mm3, dword ptr [esp + 094h]
je short loc_7bc7dd
punpckldq mm1, mm1
pfmul mm3, mm1
pfmul mm2, mm1
loc_7bc7dd:
punpckldq mm3, mm0
movq qword ptr [esp + 07Ch], mm2
movq qword ptr [esp + 084h], mm3
mov esi, dword ptr [esp + 4]
mov ebx, dword ptr [esp + 8]
add esp, 0Ch
mov eax, dword ptr [ebp + 8]
movq mm2, qword ptr [esp + 070h]
movq mm3, qword ptr [esp + 078h]
movq mm4, mm2
movq mm5, mm3
movq mm0, qword ptr [esp + 010h]
punpckhdq mm4, mm2
punpckhdq mm5, mm3
movq mm1, qword ptr [esp + 018h]
punpckldq mm4, mm2
punpckldq mm5, mm3
movq mm6, mm4
movq mm7, mm5
pfmul mm2, mm1
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
pxor mm2, qword ptr ds:[unk_881c58]
pfmul mm5, mm0
pfmul mm4, mm1
pfadd mm2, mm3
movq mm3, qword ptr [esp + 070h]
pfsub mm4, mm5
movq mm5, qword ptr [esp + 078h]
pfmul mm7, mm1
pxor mm6, qword ptr ds:[unk_881c58]
pfacc mm4, mm2
pfmul mm6, mm0
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
movq qword ptr [eax], mm4
pfmul mm5, mm1
pfadd mm6, mm7
pfsub mm5, mm3
pfacc mm6, mm5
movq qword ptr [eax + 8], mm6
movq mm0, qword ptr [esp + 020h]
movq mm1, mm0
movq mm2, qword ptr [esp + 028h]
movq mm3, mm2
pfmul mm0, mm0
pfmul mm2, mm2
pfadd mm0, mm2
pfacc mm0, mm0
movq mm5, mm0
pfrcp mm4, mm0
pfcmpgt mm5, qword ptr ds:[unk_881cb0]
pxor mm1, qword ptr ds:[unk_881d10]
pxor mm3, qword ptr ds:[unk_881c58]
pfrcpit1 mm0, mm4
pand mm1, mm5
pand mm3, mm5
pfrcpit2 mm0, mm4
pfmul mm1, mm0
pfmul mm3, mm0
movq qword ptr [esp + 040h], mm1
movq qword ptr [esp + 048h], mm3
movq mm2, qword ptr [esp + 010h]
movq mm3, qword ptr [esp + 018h]
movq mm4, mm2
movq mm5, mm3
movq mm0, qword ptr [esp + 040h]
punpckhdq mm4, mm2
punpckhdq mm5, mm3
movq mm1, qword ptr [esp + 048h]
punpckldq mm4, mm2
punpckldq mm5, mm3
movq mm6, mm4
movq mm7, mm5
pfmul mm2, mm1
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
pxor mm2, qword ptr ds:[unk_881c58]
pfmul mm5, mm0
pfmul mm4, mm1
pfadd mm2, mm3
movq mm3, qword ptr [esp + 010h]
pfsub mm4, mm5
movq mm5, qword ptr [esp + 018h]
pfmul mm7, mm1
pxor mm6, qword ptr ds:[unk_881c58]
pfacc mm4, mm2
pfmul mm6, mm0
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
movq qword ptr [esp + 080h], mm4
pfmul mm5, mm1
pfadd mm6, mm7
pfsub mm5, mm3
pfacc mm6, mm5
movq qword ptr [esp + 088h], mm6
movq mm2, qword ptr [esp + 030h]
movq mm3, qword ptr [esp + 038h]
movq mm4, mm2
movq mm5, mm3
movq mm0, qword ptr [esp + 040h]
punpckhdq mm4, mm2
punpckhdq mm5, mm3
movq mm1, qword ptr [esp + 048h]
punpckldq mm4, mm2
punpckldq mm5, mm3
movq mm6, mm4
movq mm7, mm5
pfmul mm2, mm1
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
pxor mm2, qword ptr ds:[unk_881c58]
pfmul mm5, mm0
pfmul mm4, mm1
pfadd mm2, mm3
movq mm3, qword ptr [esp + 030h]
pfsub mm4, mm5
movq mm5, qword ptr [esp + 038h]
pfmul mm7, mm1
pxor mm6, qword ptr ds:[unk_881c58]
pfacc mm4, mm2
pfmul mm6, mm0
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
movq qword ptr [esp + 090h], mm4
pfmul mm5, mm1
pfadd mm6, mm7
pfsub mm5, mm3
pfacc mm6, mm5
movq qword ptr [esp + 098h], mm6
sub esp, 0Ch
movq mm1, qword ptr [esp + 08Ch]
movq mm2, qword ptr [esp + 094h]
movq mm3, mm2
punpckhdq mm3, mm3
movq mm0, mm3
pfcmpge mm3, qword ptr ds:[unk_881cc8]
movd ecx, mm3
test ecx, ecx
jne short loc_7bcaae
call near ptr sub_7c3b40
movd dword ptr [esp], mm0
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], ebx
call near ptr sub_7c4220
movq mm3, mm0
mov esi, dword ptr [esp + 4]
pand mm3, qword ptr ds:[unk_881c80]
mov ebx, dword ptr [esp + 8]
pfcmpge mm3, qword ptr ds:[unk_881c88]
movd ecx, mm3
movq mm1, qword ptr [esp + 08Ch]
movq mm2, qword ptr [esp + 094h]
test ecx, ecx
je short loc_7bcaae
movd mm3, dword ptr [esp]
pfrcp mm4, mm0
punpckldq mm3, mm3
pfrcpit1 mm0, mm4
pfrcpit2 mm0, mm4
pfmul mm3, mm0
pfmul mm1, mm3
pfmul mm2, mm3
loc_7bcaae:
pand mm2, qword ptr ds:[unk_881c90]
movq qword ptr [esp + 05Ch], mm1
movq qword ptr [esp + 064h], mm2
add esp, 0Ch
sub esp, 0Ch
movq mm1, qword ptr [esp + 09Ch]
movq mm2, qword ptr [esp + 0A4h]
movq mm3, mm2
punpckhdq mm3, mm3
movq mm0, mm3
pfcmpge mm3, qword ptr ds:[unk_881cc8]
movd ecx, mm3
test ecx, ecx
jne short loc_7bcb53
call near ptr sub_7c3b40
movd dword ptr [esp], mm0
mov dword ptr [esp + 4], esi
mov dword ptr [esp + 8], ebx
call near ptr sub_7c4220
movq mm3, mm0
mov esi, dword ptr [esp + 4]
pand mm3, qword ptr ds:[unk_881c80]
mov ebx, dword ptr [esp + 8]
pfcmpge mm3, qword ptr ds:[unk_881c88]
movd ecx, mm3
movq mm1, qword ptr [esp + 09Ch]
movq mm2, qword ptr [esp + 0A4h]
test ecx, ecx
je short loc_7bcb53
movd mm3, dword ptr [esp]
pfrcp mm4, mm0
punpckldq mm3, mm3
pfrcpit1 mm0, mm4
pfrcpit2 mm0, mm4
pfmul mm3, mm0
pfmul mm1, mm3
pfmul mm2, mm3
loc_7bcb53:
pand mm2, qword ptr ds:[unk_881c90]
movq qword ptr [esp + 06Ch], mm1
movq qword ptr [esp + 074h], mm2
add esp, 0Ch
movq mm0, qword ptr [esp + 050h]
movq mm1, qword ptr [esp + 058h]
pfadd mm0, qword ptr [esp + 060h]
pfadd mm1, qword ptr [esp + 068h]
pfmul mm0, qword ptr ds:[unk_882930]
pfmul mm1, qword ptr ds:[unk_882930]
movq qword ptr [esp + 080h], mm0
movq qword ptr [esp + 088h], mm1
sub esp, 0Ch
movq mm0, qword ptr [esp + 08Ch]
movd mm1, dword ptr [esp + 094h]
pfmul mm0, mm0
pfmul mm1, mm1
pfadd mm0, mm1
pfacc mm0, mm0
pfrsqrt mm1, mm0
movq mm2, mm1
pfmul mm1, mm1
mov dword ptr [esp + 4], esi
pfrsqit1 mm1, mm0
mov dword ptr [esp + 8], ebx
pfrcpit2 mm1, mm2
movd dword ptr [esp], mm1
pfmul mm0, mm1
call near ptr sub_7c4120
movq mm1, mm0
pand mm0, qword ptr ds:[unk_881c78]
pfcmpge mm0, qword ptr ds:[unk_881c88]
punpckhdq mm0, mm0
movd ecx, mm0
movq mm2, qword ptr [esp + 08Ch]
movq mm0, mm1
punpckhdq mm1, mm1
test ecx, 1
pfmul mm1, qword ptr [esp]
movd mm3, dword ptr [esp + 094h]
je short loc_7bcc2e
punpckldq mm1, mm1
pfmul mm3, mm1
pfmul mm2, mm1
loc_7bcc2e:
punpckldq mm3, mm0
movq qword ptr [esp + 07Ch], mm2
movq qword ptr [esp + 084h], mm3
mov esi, dword ptr [esp + 4]
mov ebx, dword ptr [esp + 8]
add esp, 0Ch
mov eax, dword ptr [ebp + 0Ch]
movq mm2, qword ptr [esp + 070h]
movq mm3, qword ptr [esp + 078h]
movq mm4, mm2
movq mm5, mm3
movq mm0, qword ptr [esp + 020h]
punpckhdq mm4, mm2
punpckhdq mm5, mm3
movq mm1, qword ptr [esp + 028h]
punpckldq mm4, mm2
punpckldq mm5, mm3
movq mm6, mm4
movq mm7, mm5
pfmul mm2, mm1
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
pxor mm2, qword ptr ds:[unk_881c58]
pfmul mm5, mm0
pfmul mm4, mm1
pfadd mm2, mm3
movq mm3, qword ptr [esp + 070h]
pfsub mm4, mm5
movq mm5, qword ptr [esp + 078h]
pfmul mm7, mm1
pxor mm6, qword ptr ds:[unk_881c58]
pfacc mm4, mm2
pfmul mm6, mm0
pxor mm5, qword ptr ds:[unk_881c58]
pfmul mm3, mm0
movq qword ptr [eax], mm4
pfmul mm5, mm1
pfadd mm6, mm7
pfsub mm5, mm3
pfacc mm6, mm5
movq qword ptr [eax + 8], mm6
mov eax, dword ptr [ebp + 010h]
movq mm0, qword ptr [esp + 020h]
movq mm1, qword ptr [esp + 028h]
movq qword ptr [eax], mm0
movq qword ptr [eax + 8], mm1
mov esp, ebp
pop ebp
femms
ret 01Ch
.text ends
end
