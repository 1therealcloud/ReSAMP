.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7ad316:near
extern unk_862d10:byte
extern unk_8dcf10:byte
extern unk_8dcf34:byte
public sub_79e96a
public loc_79e992
public loc_79e9c0
public loc_79e9c7
public loc_79e9f9
public loc_79ea0d
public loc_79ea13
public loc_79ea44
public loc_79ea52
public loc_79ea5d
public loc_79ea71
public loc_79eb1a
public loc_79eb4a
public loc_79eb57
public loc_79eb7d
public loc_79ebff
public loc_79ec2a
public loc_79ec2e
public loc_79ec48
public loc_79ec57
public loc_79ec7e
public loc_79ec8d
public loc_79eca4
public loc_79ecac
public loc_79ecae
public loc_79ecbc
public loc_79ecd9
public loc_79ece0
public loc_79ecfb
public loc_79ed1b
public loc_79ed4e
public loc_79ed7c
public loc_79eda0
public loc_79eda8
public loc_79edab
public loc_79edad
.text segment byte public use32 'CODE'
sub_79e96a:
push ebp
lea ebp, [esp - 074h]
sub esp, 0124h
push edi
mov edi, ecx
mov eax, dword ptr [edi + 030h]
and eax, 0FFFFh
cmp eax, 0104h
mov dword ptr [ebp + 070h], edi
jb short loc_79e992
xor eax, eax
inc eax
jmp near ptr loc_79edad
loc_79e992:
mov eax, dword ptr [edi + 098h]
push ebx
push esi
xor ecx, ecx
xor esi, esi
push 3
inc ecx
pop ebx
mov dword ptr [ebp + 05Ch], esi
mov dword ptr [ebp + 030h], esi
mov dword ptr [ebp + 034h], ecx
mov dword ptr [ebp + 038h], 2
mov dword ptr [ebp + 03Ch], ebx
mov eax, dword ptr [eax]
and eax, 0FFFFFFh
cmp eax, ebx
je short loc_79e9c7
loc_79e9c0:
mov eax, ecx
jmp near ptr loc_79edab
loc_79e9c7:
push ebx
lea eax, [ebp + 030h]
push eax
lea eax, [ebp - 070h]
push eax
lea eax, [ebp + 05Ch]
push eax
lea eax, [ebp - 0B0h]
push eax
push dword ptr [esi*4 + unk_8dcf10]
mov ecx, edi
push dword ptr [edi + 098h]
call near ptr sub_7ad316
test eax, eax
je short loc_79e9f9
inc esi
cmp esi, 9
jb short loc_79e9c7
loc_79e9f9:
and dword ptr [ebp + 064h], 0
and dword ptr [ebp + 060h], 0
cmp esi, 4
jbe short loc_79ea0d
mov dword ptr [ebp + 060h], 1
loc_79ea0d:
test eax, eax
je short loc_79ea5d
xor esi, esi
loc_79ea13:
push ebx
lea eax, [ebp + 030h]
push eax
lea eax, [ebp - 070h]
push eax
lea eax, [ebp + 05Ch]
push eax
lea eax, [ebp - 0B0h]
push eax
push dword ptr [esi*4 + unk_8dcf34]
mov ecx, edi
push dword ptr [edi + 098h]
call near ptr sub_7ad316
test eax, eax
je short loc_79ea44
inc esi
cmp esi, ebx
jb short loc_79ea13
loc_79ea44:
and dword ptr [ebp + 060h], 0
xor ecx, ecx
inc ecx
cmp esi, ecx
jbe short loc_79ea52
mov dword ptr [ebp + 060h], ecx
loc_79ea52:
test eax, eax
mov dword ptr [ebp + 064h], ecx
jne near ptr loc_79e9c0
loc_79ea5d:
and dword ptr [ebp + 068h], 0
mov ebx, dword ptr [edi + 014h]
mov dword ptr [ebp + 058h], 0Ch
lea eax, [ebp + 040h]
sub dword ptr [ebp + 058h], eax
loc_79ea71:
mov edx, dword ptr [ebp + 068h]
mov ecx, edx
shl ecx, 2
mov esi, dword ptr [ebp + ecx*1 - 060h]
mov eax, dword ptr [ebx + esi*4]
cmp dword ptr [eax + 0Ch], edx
jne near ptr loc_79eca4
cmp dword ptr [ebp + 07Ch], 0
je near ptr loc_79eb57
cmp dword ptr [eax + 02Ch], -1
jne near ptr loc_79eca4
mov edi, dword ptr [eax]
mov ebx, dword ptr [ebp + 070h]
cmp edi, dword ptr [ebx + 058h]
jne near ptr loc_79eca4
movzx edi, byte ptr [eax + 051h]
inc edx
cmp edi, edx
jne near ptr loc_79eca4
cmp byte ptr [eax + 050h], 5
jne near ptr loc_79eca4
cmp dword ptr [ebp + 060h], 0
mov dword ptr [ebp + ecx*1 + 040h], esi
jne short loc_79eb1a
cmp dword ptr [eax + 020h], 080000h
jne near ptr loc_79eca4
mov edi, dword ptr [eax + 024h]
lea ebx, [ebp + ecx*1 - 040h]
mov edx, dword ptr [ebx]
cmp edx, edi
mov dword ptr [ebp + 06Ch], edi
jne near ptr loc_79ec2a
mov eax, dword ptr [ebp + ecx*1 - 030h]
mov esi, dword ptr [ebx - 010h]
cmp eax, esi
jne near ptr loc_79ec2a
lea edx, [ebp + ecx*1 - 020h]
mov eax, dword ptr [edx]
cmp eax, dword ptr [ebx + 030h]
jne near ptr loc_79ec2a
cmp dword ptr [ebp + ecx*1 - 030h], eax
je near ptr loc_79ec48
jmp near ptr loc_79ec2a
loc_79eb1a:
cmp dword ptr [eax + 020h], 0
jne near ptr loc_79eca4
lea ebx, [ebp + ecx*1 - 040h]
cmp dword ptr [ebx], esi
jne short loc_79eb4a
mov edi, dword ptr [ebp + ecx*1 - 030h]
mov esi, dword ptr [ebx - 010h]
cmp edi, esi
jne short loc_79eb4a
lea edx, [ebp + ecx*1 - 020h]
mov eax, dword ptr [edx]
cmp eax, dword ptr [ebx + 030h]
jne short loc_79eb4a
cmp edi, eax
je near ptr loc_79ec48
loc_79eb4a:
mov eax, dword ptr [ebp + ecx*1 - 060h]
cmp dword ptr [ebp + ecx*1 - 030h], eax
jmp near ptr loc_79ec2e
loc_79eb57:
cmp dword ptr [ebp + 060h], 0
je short loc_79eb7d
mov edx, dword ptr [ebp + 070h]
mov eax, dword ptr [eax]
mov edx, dword ptr [edx + 010h]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 5], 1
je near ptr loc_79eca4
lea edx, [ebp + ecx*1 + 040h]
mov dword ptr [edx], esi
jmp near ptr loc_79ebff
loc_79eb7d:
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je near ptr loc_79eca4
mov esi, dword ptr [ebp + 070h]
mov edx, dword ptr [esi + 018h]
mov eax, dword ptr [edx + eax*4]
cmp dword ptr [eax], 025000003h
jne near ptr loc_79eca4
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ecx + eax*1]
mov esi, dword ptr [esi + 010h]
mov dword ptr [ebp + 06Ch], edx
mov edx, dword ptr [ebx + edx*4]
mov edi, dword ptr [edx]
mov edi, dword ptr [esi + edi*4]
test byte ptr [edi + 5], 1
je near ptr loc_79eca4
mov edi, dword ptr [ebp + 068h]
cmp dword ptr [edx + 0Ch], edi
jne near ptr loc_79eca4
mov edi, dword ptr [ebp + 058h]
add edi, eax
lea edx, [ebp + ecx*1 + 040h]
mov eax, dword ptr [edi + edx*1]
mov ebx, dword ptr [ebx + eax*4]
mov eax, dword ptr [ebx]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 4], 080h
je near ptr loc_79eca4
fld qword ptr [ebx + 010h]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 044h
jp near ptr loc_79eca4
mov eax, dword ptr [ebp + 06Ch]
mov dword ptr [edx], eax
loc_79ebff:
mov edi, dword ptr [edx]
lea ebx, [ebp + ecx*1 - 040h]
mov eax, dword ptr [ebx]
cmp eax, edi
mov dword ptr [ebp + 06Ch], edi
jne short loc_79ec2a
mov eax, dword ptr [ebp + ecx*1 - 030h]
mov esi, dword ptr [ebx - 010h]
cmp eax, esi
jne short loc_79ec2a
lea edx, [ebp + ecx*1 - 020h]
mov eax, dword ptr [edx]
cmp eax, dword ptr [ebx + 030h]
jne short loc_79ec2a
cmp dword ptr [ebp + ecx*1 - 030h], eax
je short loc_79ec48
loc_79ec2a:
cmp dword ptr [ebp + ecx*1 - 030h], edi
loc_79ec2e:
jne short loc_79eca4
mov edi, dword ptr [ebx]
mov esi, dword ptr [ebx - 010h]
cmp edi, esi
jne short loc_79eca4
lea edx, [ebp + ecx*1 - 020h]
mov eax, dword ptr [edx]
cmp eax, dword ptr [ebx + 030h]
jne short loc_79eca4
cmp edi, eax
jne short loc_79eca4
loc_79ec48:
cmp dword ptr [ebp + 064h], 0
mov dword ptr [ebp + ecx*1 + 04Ch], esi
je short loc_79ec57
cmp eax, dword ptr [edx + 020h]
jne short loc_79eca4
loc_79ec57:
mov eax, dword ptr [ebp + 070h]
mov ebx, dword ptr [eax + 014h]
mov eax, dword ptr [ebx + esi*4]
mov eax, dword ptr [eax + 0Ch]
cmp eax, dword ptr [ebp + 068h]
jne short loc_79eca4
inc dword ptr [ebp + 068h]
cmp dword ptr [ebp + 068h], 3
jb near ptr loc_79ea71
xor esi, esi
xor eax, eax
cmp dword ptr [ebp + 05Ch], esi
jbe short loc_79ec8d
loc_79ec7e:
mov ecx, dword ptr [ebp + eax*4 - 0B0h]
inc eax
mov dword ptr [ecx], esi
cmp eax, dword ptr [ebp + 05Ch]
jb short loc_79ec7e
loc_79ec8d:
push 038h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79ecac
mov ecx, eax
call near ptr sub_7851ab
mov ebx, eax
jmp short loc_79ecae
loc_79eca4:
xor eax, eax
inc eax
jmp near ptr loc_79edab
loc_79ecac:
xor ebx, ebx
loc_79ecae:
cmp ebx, esi
jne short loc_79ecbc
mov eax, 08007000Eh
jmp near ptr loc_79edab
loc_79ecbc:
cmp dword ptr [ebp + 07Ch], esi
push esi
mov esi, dword ptr [ebp + 070h]
mov eax, dword ptr [esi + 098h]
push dword ptr [eax + 0Ch]
mov ecx, ebx
je short loc_79ecd9
push 6
push 0EE000003h
jmp short loc_79ece0
loc_79ecd9:
push 9
push 0EF000003h
loc_79ece0:
call near ptr sub_785202
mov edi, eax
test edi, edi
mov ecx, ebx
jge short loc_79ecfb
push 1
call near ptr sub_784bd1
mov eax, edi
jmp near ptr loc_79edab
loc_79ecfb:
push dword ptr [esi + 098h]
call near ptr sub_7854e4
test eax, eax
mov dword ptr [ebp + 064h], eax
jge short loc_79ed1b
push 1
mov ecx, ebx
call near ptr sub_784bd1
jmp near ptr loc_79eda8
loc_79ed1b:
mov edx, dword ptr [ebp + 070h]
mov eax, dword ptr [edx + 098h]
mov ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [eax + 010h]
mov edi, dword ptr [ebx + 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
push 0Ch
pop eax
lea ecx, [ebp + 04Ch]
lea esi, [ebp + 040h]
sub ecx, eax
sub esi, eax
mov dword ptr [ebp + 06Ch], esi
loc_79ed4e:
cmp dword ptr [ebp + 07Ch], 0
mov esi, dword ptr [edx + 098h]
mov esi, dword ptr [esi + 8]
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [esi]
mov dword ptr [eax + edi*1 - 0Ch], esi
mov esi, dword ptr [ebx + 8]
mov edi, dword ptr [ecx + eax*1]
mov dword ptr [eax + esi*1], edi
jne short loc_79ed7c
mov edi, dword ptr [ebp + 06Ch]
mov esi, dword ptr [ebx + 8]
mov edi, dword ptr [edi + eax*1]
mov dword ptr [eax + esi*1 + 0Ch], edi
loc_79ed7c:
add eax, 4
cmp eax, 018h
jb short loc_79ed4e
mov ecx, dword ptr [edx + 018h]
lea esi, [edx + 094h]
mov eax, dword ptr [esi]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_79eda0
push 1
call near ptr sub_784bd1
mov edx, dword ptr [ebp + 070h]
loc_79eda0:
mov eax, dword ptr [esi]
mov ecx, dword ptr [edx + 018h]
mov dword ptr [ecx + eax*4], ebx
loc_79eda8:
mov eax, dword ptr [ebp + 064h]
loc_79edab:
pop esi
pop ebx
loc_79edad:
pop edi
add ebp, 074h
leave
ret 4
.text ends
end
