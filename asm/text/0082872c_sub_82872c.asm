.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern aAtan:byte
extern aCeil:byte
extern aExp:byte
extern aExp10:byte
extern aExp2:byte
extern aFloor:byte
extern aLog:byte
extern aLog10:byte
extern aLog2:byte
extern aModf:byte
extern aPow:byte
extern sub_82aad4:near
extern unk_8e3128:byte
extern unk_8e31bc:byte
public sub_82872c
public loc_828789
public loc_82879c
public loc_8287a8
public loc_8287b7
public loc_8287c3
public loc_8287d2
public loc_8287d9
public loc_8287e5
public loc_82880a
public loc_828813
public loc_82881f
public loc_828826
public loc_828855
public loc_828861
public loc_8288a2
public loc_8288ae
public loc_8288ba
public loc_8288ca
public loc_8288da
public loc_8288e1
public loc_8288e8
public loc_828923
public loc_82892c
public loc_828948
public loc_82894f
public loc_828957
public loc_828960
public loc_828969
public loc_828970
public loc_82897a
public loc_8289ad
public loc_8289b2
.text segment byte public use32 'CODE'
sub_82872c:
push ebp
mov ebp, esp
sub esp, 024h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov ecx, 0A1h
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 014h]
cmp eax, ecx
push esi
jg near ptr loc_828861
je near ptr loc_828855
cmp eax, 018h
jg near ptr loc_8287e5
je short loc_8287d2
push 2
pop ecx
sub eax, ecx
je short loc_8287c3
dec eax
je short loc_8287b7
sub eax, 5
je short loc_8287a8
dec eax
je short loc_82879c
sub eax, 5
je short loc_828789
dec eax
jne near ptr loc_8289b2
mov dword ptr [ebp - 020h], offset aExp
jmp near ptr loc_828826
loc_828789:
mov dword ptr [ebp - 024h], 3
mov dword ptr [ebp - 020h], offset aExp
jmp near ptr loc_8288e8
loc_82879c:
mov dword ptr [ebp - 020h], offset aLog10
jmp near ptr loc_82894f
loc_8287a8:
mov dword ptr [ebp - 024h], ecx
mov dword ptr [ebp - 020h], offset aLog10
jmp near ptr loc_8288e8
loc_8287b7:
mov dword ptr [ebp - 020h], offset aLog
jmp near ptr loc_82894f
loc_8287c3:
mov dword ptr [ebp - 024h], ecx
mov dword ptr [ebp - 020h], offset aLog
jmp near ptr loc_8288e8
loc_8287d2:
mov dword ptr [ebp - 024h], 3
loc_8287d9:
mov dword ptr [ebp - 020h], offset aPow
jmp near ptr loc_8288e8
loc_8287e5:
sub eax, 019h
je short loc_82881f
dec eax
je short loc_828813
dec eax
je short loc_82880a
dec eax
je near ptr loc_828948
dec eax
jne near ptr loc_8289b2
mov dword ptr [ebp - 020h], offset aPow
jmp near ptr loc_828970
loc_82880a:
mov dword ptr [ebp - 024h], 2
jmp short loc_8287d9
loc_828813:
mov eax, dword ptr [ebp + 010h]
fld1
fstp qword ptr [eax]
jmp near ptr loc_8289b2
loc_82881f:
mov dword ptr [ebp - 020h], offset aPow
loc_828826:
mov eax, dword ptr [ebp + 8]
fld qword ptr [eax]
mov eax, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 010h]
fstp qword ptr [ebp - 01Ch]
fld qword ptr [eax]
lea eax, [ebp - 024h]
fstp qword ptr [ebp - 014h]
push eax
fld qword ptr [esi]
mov dword ptr [ebp - 024h], 4
fstp qword ptr [ebp - 0Ch]
call dword ptr ds:[unk_8e3128]
pop ecx
jmp near ptr loc_8289ad
loc_828855:
mov dword ptr [ebp - 024h], 3
jmp near ptr loc_8288e1
loc_828861:
mov ecx, 03EAh
cmp eax, ecx
jg near ptr loc_82892c
je near ptr loc_828923
sub eax, 0A2h
je short loc_8288da
sub eax, 4
je short loc_8288ca
sub eax, 4
je short loc_8288ba
dec eax
je short loc_8288ae
sub eax, 033Dh
je short loc_8288a2
dec eax
jne near ptr loc_8289b2
mov dword ptr [ebp - 020h], offset aLog10
jmp near ptr loc_828970
loc_8288a2:
mov dword ptr [ebp - 020h], offset aLog
jmp near ptr loc_828970
loc_8288ae:
mov dword ptr [ebp - 020h], offset aLog2
jmp near ptr loc_82894f
loc_8288ba:
mov dword ptr [ebp - 024h], 2
mov dword ptr [ebp - 020h], offset aLog2
jmp short loc_8288e8
loc_8288ca:
mov dword ptr [ebp - 024h], 3
mov dword ptr [ebp - 020h], offset aExp10
jmp short loc_8288e8
loc_8288da:
mov dword ptr [ebp - 024h], 4
loc_8288e1:
mov dword ptr [ebp - 020h], offset aExp2
loc_8288e8:
mov eax, dword ptr [ebp + 8]
fld qword ptr [eax]
mov eax, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 010h]
fstp qword ptr [ebp - 01Ch]
fld qword ptr [eax]
lea eax, [ebp - 024h]
fstp qword ptr [ebp - 014h]
push eax
fld qword ptr [esi]
fstp qword ptr [ebp - 0Ch]
call dword ptr ds:[unk_8e3128]
test eax, eax
pop ecx
jne near ptr loc_8289ad
call near ptr __errno
mov dword ptr [eax], 022h
jmp near ptr loc_8289ad
loc_828923:
mov dword ptr [ebp - 020h], offset aExp
jmp short loc_828970
loc_82892c:
sub eax, 03EBh
je short loc_828969
dec eax
je short loc_828960
dec eax
je short loc_828957
dec eax
je short loc_828948
dec eax
jne short loc_8289b2
mov dword ptr [ebp - 020h], offset aModf
jmp short loc_828970
loc_828948:
mov dword ptr [ebp - 020h], offset aPow
loc_82894f:
mov eax, dword ptr [ebp + 8]
mov esi, dword ptr [ebp + 010h]
jmp short loc_82897a
loc_828957:
mov dword ptr [ebp - 020h], offset aFloor
jmp short loc_828970
loc_828960:
mov dword ptr [ebp - 020h], offset aCeil
jmp short loc_828970
loc_828969:
mov dword ptr [ebp - 020h], offset aAtan
loc_828970:
mov eax, dword ptr [ebp + 8]
fld qword ptr [eax]
mov esi, dword ptr [ebp + 010h]
fstp qword ptr [esi]
loc_82897a:
fld qword ptr [eax]
mov eax, dword ptr [ebp + 0Ch]
fstp qword ptr [ebp - 01Ch]
mov dword ptr [ebp - 024h], 1
fld qword ptr [eax]
lea eax, [ebp - 024h]
fstp qword ptr [ebp - 014h]
push eax
fld qword ptr [esi]
fstp qword ptr [ebp - 0Ch]
call dword ptr ds:[unk_8e3128]
test eax, eax
pop ecx
jne short loc_8289ad
call near ptr __errno
mov dword ptr [eax], 021h
loc_8289ad:
fld qword ptr [ebp - 0Ch]
fstp qword ptr [esi]
loc_8289b2:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop esi
call near ptr sub_82aad4
leave
ret
.text ends
end
