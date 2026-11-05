.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_785538:near
extern sub_7898e8:near
extern sub_789901:near
extern sub_78a332:near
extern sub_78fec7:near
public sub_79142a
public loc_791446
public loc_791457
public loc_791460
public loc_791486
public loc_7914b7
public loc_7914de
public loc_7914e9
public loc_791520
public loc_79152b
public loc_79153e
public loc_791545
public loc_791578
public loc_79157c
public loc_79158d
public loc_791590
public loc_791596
public loc_7915b0
public loc_7915b7
public loc_7915da
public loc_7915e0
public loc_7915ee
public loc_79162e
public loc_791639
public loc_791659
public loc_791673
public loc_79167c
public loc_79168b
public loc_791699
public loc_7916a4
public loc_7916b1
public loc_7916ee
public loc_7916f7
public loc_791720
public loc_791743
public loc_79174e
public loc_791757
public loc_791763
public loc_791770
public loc_791785
public loc_791794
public loc_7917a3
public loc_7917c7
public loc_791801
public loc_791815
public loc_79181c
public loc_79182a
public loc_79183d
public loc_791843
public loc_79184d
public loc_791860
public loc_79186f
public loc_791879
public loc_79189b
public loc_7918b6
public loc_7918bc
public loc_7918dd
public loc_7918ee
public loc_791913
public loc_791919
public loc_791926
public loc_791931
.text segment byte public use32 'CODE'
sub_79142a:
push ebp
mov ebp, esp
sub esp, 050h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
push edi
xor edi, edi
test eax, eax
mov dword ptr [ebp - 014h], edi
jbe short loc_791460
mov edx, dword ptr [esi + 010h]
mov ebx, eax
loc_791446:
mov ecx, dword ptr [edx]
mov eax, dword ptr [ecx + 4]
test al, al
jns short loc_791457
test ah, 2
je short loc_791457
add edi, dword ptr [ecx + 8]
loc_791457:
add edx, 4
dec ebx
jne short loc_791446
mov dword ptr [ebp - 014h], edi
loc_791460:
mov eax, dword ptr [esi + 0Ch]
lea eax, [edi + eax*2]
shl eax, 2
mov edi, eax
shl edi, 2
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 8], eax
jne short loc_791486
mov eax, 08007000Eh
jmp near ptr loc_791931
loc_791486:
mov ecx, edi
mov edi, dword ptr [ebp - 8]
mov edx, ecx
shr ecx, 2
or eax, 0FFFFFFFFh
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor ebx, ebx
mov ecx, esi
mov dword ptr [ebp - 020h], ebx
mov dword ptr [ebp - 01Ch], ebx
call near ptr sub_7898e8
cmp dword ptr [esi + 4], ebx
mov dword ptr [ebp - 010h], ebx
jbe near ptr loc_7915b0
loc_7914b7:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ebx*4]
mov eax, dword ptr [eax + 4]
test al, al
jns near ptr loc_791596
test ah, 2
je near ptr loc_791596
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [ebp - 014h], 0
jbe short loc_79153e
mov eax, dword ptr [esi + 8]
loc_7914de:
and dword ptr [ebp - 4], 0
test eax, eax
jbe short loc_79152b
mov edx, dword ptr [esi + 014h]
loc_7914e9:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [edx + eax*4]
cmp dword ptr [eax], ebx
jne short loc_791520
cmp dword ptr [eax + 4], -1
jne short loc_791520
mov ecx, dword ptr [eax + 8]
add ecx, dword ptr [ebp - 0Ch]
mov edi, dword ptr [eax + 0Ch]
lea ecx, [edi + ecx*4]
mov edi, dword ptr [ebp - 8]
mov ecx, dword ptr [edi + ecx*4]
cmp ecx, -1
je short loc_791520
fld qword ptr [eax + 010h]
mov ecx, dword ptr [edx + ecx*4]
fcomp qword ptr [ecx + 010h]
fnstsw ax
test ah, 044h
jp short loc_79152b
loc_791520:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 8]
jb short loc_7914e9
loc_79152b:
mov eax, dword ptr [esi + 8]
cmp dword ptr [ebp - 4], eax
je short loc_79153e
inc dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [ebp - 014h]
jb short loc_7914de
loc_79153e:
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_791596
loc_791545:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
cmp dword ptr [eax], ebx
jne short loc_791590
mov ecx, dword ptr [ebp - 0Ch]
add dword ptr [eax + 8], ecx
cmp dword ptr [eax + 4], -1
mov edx, dword ptr [eax + 8]
jne short loc_791590
mov ecx, dword ptr [eax + 0Ch]
mov ebx, dword ptr [ebp - 8]
lea ecx, [ecx + edx*4]
lea ecx, [ebx + ecx*4]
cmp dword ptr [ecx], -1
jne short loc_79157c
cmp dword ptr [ebp - 01Ch], edx
ja short loc_791578
inc edx
mov dword ptr [ebp - 01Ch], edx
loc_791578:
mov dword ptr [ecx], edi
jmp short loc_79158d
loc_79157c:
mov edx, dword ptr [esi + 04Ch]
mov dword ptr [eax], edx
mov ecx, dword ptr [ecx]
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [ebp - 020h], 1
loc_79158d:
mov ebx, dword ptr [ebp - 010h]
loc_791590:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_791545
loc_791596:
inc ebx
cmp ebx, dword ptr [esi + 4]
mov dword ptr [ebp - 010h], ebx
jb near ptr loc_7914b7
cmp dword ptr [ebp - 020h], 0
je short loc_7915b0
mov ecx, esi
call near ptr sub_789901
loc_7915b0:
xor edx, edx
cmp dword ptr [esi + 8], edx
jbe short loc_7915e0
loc_7915b7:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [eax]
mov edi, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + ecx*4]
mov ecx, dword ptr [ecx + 4]
test cl, cl
jns short loc_7915da
test ch, 2
jne short loc_7915da
or dword ptr [eax + 8], 0FFFFFFFFh
mov ecx, dword ptr [esi + 050h]
mov dword ptr [eax], ecx
loc_7915da:
inc edx
cmp edx, dword ptr [esi + 8]
jb short loc_7915b7
loc_7915e0:
and dword ptr [ebp - 014h], 0
cmp dword ptr [esi + 0Ch], 0
jbe near ptr loc_79186f
loc_7915ee:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 014h]
mov ebx, dword ptr [eax + ecx*4]
mov ecx, ebx
mov dword ptr [ebp - 010h], ebx
call near ptr sub_785538
test eax, eax
jne near ptr loc_791860
or eax, 0FFFFFFFFh
lea edi, [ebp - 050h]
stosd
stosd
stosd
stosd
xor ecx, ecx
xor eax, eax
lea edi, [ebp - 040h]
stosd
stosd
stosd
stosd
lea eax, [ebp - 024h]
push eax
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 018h], ecx
push ecx
jmp near ptr loc_7916b1
loc_79162e:
and dword ptr [ebp - 0Ch], 0
test eax, eax
jbe short loc_7916a4
mov ebx, dword ptr [esi + 014h]
loc_791639:
mov eax, dword ptr [ebp - 024h]
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebx + ecx*4]
mov eax, dword ptr [esi + 050h]
cmp eax, dword ptr [edx]
jne short loc_791699
cmp dword ptr [edx + 4], -1
jne short loc_791699
xor edi, edi
cmp dword ptr [ebp - 4], edi
jbe short loc_79167c
loc_791659:
mov eax, dword ptr [ebp + edi*4 - 050h]
mov eax, dword ptr [ebx + eax*4]
fld qword ptr [eax + 010h]
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jnp short loc_791673
inc edi
cmp edi, dword ptr [ebp - 4]
jb short loc_791659
loc_791673:
cmp edi, 4
je near ptr loc_791785
loc_79167c:
cmp edi, dword ptr [ebp - 4]
jne short loc_79168b
mov eax, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
mov dword ptr [ebp + eax*4 - 050h], ecx
loc_79168b:
mov ecx, dword ptr [ebp - 0Ch]
xor edx, edx
inc edx
shl edx, cl
lea eax, [ebp + edi*4 - 040h]
or dword ptr [eax], edx
loc_791699:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp - 028h]
jb short loc_791639
loc_7916a4:
inc dword ptr [ebp - 018h]
mov ebx, dword ptr [ebp - 010h]
lea eax, [ebp - 024h]
push eax
push dword ptr [ebp - 018h]
loc_7916b1:
mov ecx, ebx
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
test eax, eax
mov dword ptr [ebp - 028h], eax
jne near ptr loc_79162e
lea eax, [ebp - 040h]
push eax
lea eax, [ebp - 050h]
push eax
push dword ptr [ebp - 8]
mov ecx, esi
call near ptr sub_78fec7
test eax, eax
jl near ptr loc_791785
and dword ptr [ebp - 4], 0
lea eax, [ebp - 02Ch]
push eax
push 0
mov ecx, ebx
jmp near ptr loc_791770
loc_7916ee:
xor ecx, ecx
test eax, eax
mov dword ptr [ebp - 028h], ecx
jbe short loc_791763
loc_7916f7:
mov eax, dword ptr [ebp - 02Ch]
mov edi, dword ptr [esi + 014h]
lea ebx, [eax + ecx*4]
mov eax, dword ptr [ebx]
mov edx, dword ptr [edi + eax*4]
mov eax, dword ptr [esi + 050h]
cmp eax, dword ptr [edx]
jne short loc_791757
cmp dword ptr [edx + 4], -1
jne short loc_791757
and dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 018h], 1
shl dword ptr [ebp - 018h], cl
loc_791720:
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 018h]
shl eax, 2
test dword ptr [ebp + eax*1 - 040h], ecx
je short loc_791743
mov eax, dword ptr [ebp + eax*1 - 050h]
fld qword ptr [edx + 010h]
mov eax, dword ptr [edi + eax*4]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jnp short loc_79174e
loc_791743:
inc dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 0Ch], 4
jb short loc_791720
jmp short loc_791757
loc_79174e:
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp + eax*4 - 050h]
mov dword ptr [ebx], eax
loc_791757:
mov ecx, dword ptr [ebp - 028h]
inc ecx
cmp ecx, dword ptr [ebp - 030h]
mov dword ptr [ebp - 028h], ecx
jb short loc_7916f7
loc_791763:
inc dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 010h]
lea eax, [ebp - 02Ch]
push eax
push dword ptr [ebp - 4]
loc_791770:
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
test eax, eax
mov dword ptr [ebp - 030h], eax
jne near ptr loc_7916ee
jmp near ptr loc_791860
loc_791785:
and dword ptr [ebp - 018h], 0
lea eax, [ebp - 01Ch]
push eax
push 0
jmp near ptr loc_79184d
loc_791794:
xor edi, edi
xor ecx, ecx
test eax, eax
jbe near ptr loc_791843
mov ebx, dword ptr [esi + 050h]
loc_7917a3:
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [esi + 014h]
mov edx, dword ptr [edx + eax*4]
cmp ebx, dword ptr [edx]
jne short loc_7917c7
cmp dword ptr [edx + 4], -1
jne short loc_7917c7
mov dword ptr [ebp + edi*4 - 050h], eax
xor eax, eax
inc eax
shl eax, cl
inc edi
mov dword ptr [ebp + edi*4 - 044h], eax
loc_7917c7:
inc ecx
cmp ecx, dword ptr [ebp - 0Ch]
jb short loc_7917a3
test edi, edi
je short loc_791843
cmp edi, 4
jae short loc_791801
push 4
lea eax, [ebp + edi*4 - 050h]
pop edx
sub edx, edi
shl edx, 2
lea ebx, [ebp + edi*4 - 040h]
mov dword ptr [ebp - 030h], eax
mov ecx, edx
shr ecx, 2
xor eax, eax
mov edi, ebx
rep stosd
mov edi, dword ptr [ebp - 030h]
mov ecx, edx
shr ecx, 2
or eax, 0FFFFFFFFh
rep stosd
loc_791801:
lea eax, [ebp - 040h]
push eax
lea eax, [ebp - 050h]
push eax
push dword ptr [ebp - 8]
mov ecx, esi
call near ptr sub_78fec7
xor ecx, ecx
loc_791815:
xor eax, eax
inc eax
xor edx, edx
shl eax, cl
loc_79181c:
test dword ptr [ebp + edx*4 - 040h], eax
jne short loc_79182a
inc edx
cmp edx, 4
jb short loc_79181c
jmp short loc_79183d
loc_79182a:
shl edx, 2
not eax
and dword ptr [ebp + edx*1 - 040h], eax
mov eax, dword ptr [ebp + edx*1 - 050h]
mov edx, dword ptr [ebp - 01Ch]
mov dword ptr [edx + ecx*4], eax
loc_79183d:
inc ecx
cmp ecx, dword ptr [ebp - 0Ch]
jb short loc_791815
loc_791843:
inc dword ptr [ebp - 018h]
lea eax, [ebp - 01Ch]
push eax
push dword ptr [ebp - 018h]
loc_79184d:
mov ecx, dword ptr [ebp - 010h]
call near ptr ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jne near ptr loc_791794
loc_791860:
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_7915ee
loc_79186f:
xor ebx, ebx
cmp dword ptr [esi + 8], ebx
mov dword ptr [ebp - 030h], ebx
jbe short loc_7918bc
loc_791879:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov edi, dword ptr [edx + ecx*4]
mov edx, dword ptr [esi + 050h]
cmp edx, ecx
jne short loc_79189b
cmp dword ptr [eax + 8], -1
jne short loc_79189b
mov ecx, dword ptr [esi + 04Ch]
mov dword ptr [eax], ecx
jmp short loc_7918b6
loc_79189b:
mov ecx, dword ptr [edi + 4]
test cl, cl
jns short loc_7918b6
test cl, 020h
je short loc_7918b6
cmp dword ptr [eax + 4], -1
mov dword ptr [eax], edx
je short loc_7918b6
mov dword ptr [ebp - 030h], 1
loc_7918b6:
inc ebx
cmp ebx, dword ptr [esi + 8]
jb short loc_791879
loc_7918bc:
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
or dword ptr [eax + 4], 020h
xor edx, edx
cmp dword ptr [ebp - 030h], edx
je short loc_7918dd
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
or byte ptr [eax + 5], 2
loc_7918dd:
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [eax + 8], edx
cmp dword ptr [esi + 8], edx
jbe short loc_791919
loc_7918ee:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [esi + 050h]
cmp ecx, dword ptr [eax]
jne short loc_791913
cmp dword ptr [eax + 4], -1
jne short loc_791913
mov edi, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + ecx*4]
mov eax, dword ptr [eax + 8]
cmp dword ptr [ecx + 8], eax
ja short loc_791913
inc eax
mov dword ptr [ecx + 8], eax
loc_791913:
inc edx
cmp edx, dword ptr [esi + 8]
jb short loc_7918ee
loc_791919:
cmp dword ptr [ebp - 020h], 0
je short loc_791926
mov ecx, esi
call near ptr sub_78a332
loc_791926:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
pop ecx
xor eax, eax
loc_791931:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
