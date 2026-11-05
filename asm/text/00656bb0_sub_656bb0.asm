.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_5f36f0:near
extern sub_5f3ac0:near
extern sub_5f3b70:near
extern sub_5f3bc0:near
extern sub_63a040:near
extern sub_6544f0:near
extern unk_8d22b0:byte
public sub_656bb0
public loc_656c52
public loc_656c9d
public loc_656cd2
public loc_656ce7
public loc_656d4d
public loc_656d62
public loc_656d9c
public loc_656db0
public loc_656dd5
public loc_656de3
public loc_656e13
public loc_656e40
.text segment byte public use32 'CODE'
sub_656bb0:
sub esp, 09Ch
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
push edi
mov edi, dword ptr [esp + 0B0h]
push eax
push edi
call near ptr sub_5f3bc0
mov ecx, dword ptr [esi + 01Ch]
push ecx
lea ebx, [esi + 010h]
push ebx
mov ebp, eax
call near ptr sub_5f3ac0
add esp, 010h
cmp ebp, eax
jne short loc_656c52
mov edx, dword ptr ds:[unk_8d22b0]
lea eax, [esp + 020h]
mov dword ptr ds:[unk_8d22b0], 03F333333h
mov ecx, dword ptr [esi + 01Ch]
push eax
push ecx
push edi
mov dword ptr [esp + 028h], edx
call near ptr sub_5f3b70
mov eax, dword ptr [esi + 01Ch]
lea edx, [esp + 01Ch]
push edx
push eax
push ebx
call near ptr sub_5f36f0
mov ecx, dword ptr [esp + 034h]
mov dword ptr ds:[unk_8d22b0], ecx
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [eax]
add esp, 018h
cmp ecx, 8
jge near ptr loc_656e13
lea edx, [ecx + ecx*2]
lea ecx, [eax + edx*4 + 4]
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 8], edx
inc dword ptr [eax]
jmp near ptr loc_656e13
loc_656c52:
mov eax, dword ptr ds:[unk_8d22b0]
lea ecx, [esp + 010h]
mov dword ptr ds:[unk_8d22b0], 03F333333h
mov edx, dword ptr [esi + 01Ch]
push ecx
push edx
push edi
mov dword ptr [esp + 038h], eax
call near ptr sub_5f3b70
mov ecx, dword ptr [esi + 01Ch]
lea eax, [esp + 03Ch]
push eax
push ecx
push ebx
call near ptr sub_5f36f0
mov edx, dword ptr [esp + 044h]
mov dword ptr ds:[unk_8d22b0], edx
mov eax, dword ptr [edi + 014h]
add esp, 018h
test eax, eax
lea ecx, [eax + 030h]
jne short loc_656c9d
lea ecx, [edi + 4]
loc_656c9d:
test eax, eax
fld dword ptr [esp + 018h]
mov edx, dword ptr [ecx]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 028h], ecx
je short loc_656cd2
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [edi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [edi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_656ce7
loc_656cd2:
mov eax, dword ptr [esp + 014h]
fstp st(0)
mov ecx, dword ptr [esp + 018h]
fstp st(0)
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], eax
mov dword ptr [edi + 0Ch], ecx
loc_656ce7:
mov edx, ebx
mov ebp, dword ptr [edx]
mov eax, dword ptr [edx + 4]
mov ecx, dword ptr [edx + 8]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 030h]
mov dword ptr [esp + 044h], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
push edi
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr sub_6544f0
fstp st(0)
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
mov ecx, ebx
mov dword ptr [ecx], ebp
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_656d4d
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 038h], edx
jmp short loc_656d62
loc_656d4d:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [edi + 4], eax
mov dword ptr [edi + 8], ecx
mov dword ptr [edi + 0Ch], edx
loc_656d62:
mov edi, dword ptr [esi + 020h]
push edi
lea ecx, [esp + 04Ch]
call near ptr sub_63a040
mov dword ptr [edi], 0
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [eax]
cmp ecx, 8
jge short loc_656d9c
lea ecx, [ecx + ecx*2]
lea edx, [eax + ecx*4 + 4]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [edx + 8], ecx
inc dword ptr [eax]
loc_656d9c:
mov eax, dword ptr [esp + 048h]
test eax, eax
jle short loc_656de3
lea edx, [esp + 04Ch]
mov dword ptr [esp + 01Ch], eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_656db0:
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [eax]
cmp ecx, 8
jge short loc_656dd5
lea ecx, [ecx + ecx*2]
lea ecx, [eax + ecx*4 + 4]
mov edi, edx
mov ebp, dword ptr [edi]
mov dword ptr [ecx], ebp
mov ebp, dword ptr [edi + 4]
mov edi, dword ptr [edi + 8]
mov dword ptr [ecx + 4], ebp
mov dword ptr [ecx + 8], edi
inc dword ptr [eax]
loc_656dd5:
mov eax, dword ptr [esp + 01Ch]
add edx, 0Ch
dec eax
mov dword ptr [esp + 01Ch], eax
jne short loc_656db0
loc_656de3:
mov edx, dword ptr ds:[unk_8d22b0]
lea eax, [esp + 010h]
mov dword ptr ds:[unk_8d22b0], 03F333333h
mov ecx, dword ptr [esi + 01Ch]
push eax
push ecx
push ebx
mov dword ptr [esp + 038h], edx
call near ptr sub_5f36f0
mov edx, dword ptr [esp + 038h]
add esp, 0Ch
mov dword ptr ds:[unk_8d22b0], edx
loc_656e13:
mov esi, dword ptr [esi + 020h]
fld dword ptr ds:[fZero]
mov eax, dword ptr [esi]
cmp eax, 8
jge short loc_656e40
mov edx, dword ptr [esp + 010h]
lea eax, [eax + eax*2]
lea ecx, [esi + eax*4 + 4]
mov dword ptr [ecx], edx
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
inc dword ptr [esi]
loc_656e40:
pop edi
pop esi
pop ebp
pop ebx
add esp, 09Ch
ret 4
db 090h,090h,090h
.text ends
end
