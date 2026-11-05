.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_730330:near
extern unk_8d6084:byte
extern unk_c87e48:byte
extern unk_c87e50:byte
extern unk_c87e54:byte
extern unk_c87fc8:byte
extern unk_c87fd0:byte
extern unk_c87fd4:byte
extern unk_c87fd8:byte
extern unk_c87fdc:byte
public sub_730d30
public loc_730da9
public loc_730dbc
public loc_730df2
public loc_730e27
public loc_730e31
.text segment byte public use32 'CODE'
sub_730d30:
mov al, byte ptr ds:[unk_8d6084]
sub esp, 014h
test al, al
push esi
push edi
je near ptr loc_730e27
mov edi, dword ptr [esp + 020h]
mov eax, dword ptr [edi]
lea ecx, [esp + 8]
push ecx
push edi
call dword ptr [eax + 034h]
mov edx, dword ptr [esp + 018h]
shr edx, 1
dec edx
mov eax, 051EB851Fh
mul edx
shr edx, 5
cmp edx, 010h
jge short loc_730dbc
lea esi, [edx + edx*2]
mov eax, dword ptr [esi*8 + unk_c87e54]
mov ecx, dword ptr [esi*8 + unk_c87e50]
lea esi, [esi*8 + unk_c87e48]
inc eax
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esi + 010h]
cmp eax, ecx
jl short loc_730da9
lea edx, [ecx + ecx*1]
push edx
mov ecx, esi
call near ptr sub_730330
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 8]
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esi + 010h]
cmp eax, ecx
jge near ptr loc_730e31
loc_730da9:
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + eax*4], edi
mov eax, dword ptr [esi + 010h]
inc eax
pop edi
mov dword ptr [esi + 010h], eax
pop esi
add esp, 014h
ret
loc_730dbc:
mov esi, dword ptr ds:[unk_c87fd4]
mov eax, dword ptr ds:[unk_c87fd8]
mov ecx, dword ptr ds:[unk_c87fd0]
inc esi
cmp eax, ecx
mov dword ptr ds:[unk_c87fd4], esi
jge short loc_730df2
mov edx, dword ptr ds:[unk_c87fdc]
mov dword ptr [edx + eax*4], edi
mov eax, dword ptr ds:[unk_c87fd8]
inc eax
pop edi
mov dword ptr ds:[unk_c87fd8], eax
pop esi
add esp, 014h
ret
loc_730df2:
lea eax, [ecx + ecx*1]
push eax
mov ecx, offset unk_c87fc8
call near ptr sub_730330
mov eax, dword ptr ds:[unk_c87fd8]
cmp eax, dword ptr ds:[unk_c87fd0]
jge short loc_730e31
mov ecx, dword ptr ds:[unk_c87fdc]
mov dword ptr [ecx + eax*4], edi
mov eax, dword ptr ds:[unk_c87fd8]
inc eax
pop edi
mov dword ptr ds:[unk_c87fd8], eax
pop esi
add esp, 014h
ret
loc_730e27:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_730e31:
pop edi
pop esi
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
