.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _calloc:near
extern unk_8e2c30:byte
extern unk_8e2c40:byte
extern unk_8e2ca0:byte
extern unk_8e2eb0:byte
extern unk_c9c300:byte
extern unk_c9c418:byte
extern unk_c9d420:byte
public ___initstdio
public loc_823ef9
public loc_823eff
public loc_823f04
public loc_823f35
public loc_823f3e
public loc_823f43
public loc_823f5b
public loc_823f7b
public loc_823f7e
.text segment byte public use32 'CODE'
___initstdio:
mov eax, dword ptr ds:[unk_c9d420]
test eax, eax
push esi
push 014h
pop esi
jne short loc_823ef9
mov eax, 0200h
jmp short loc_823eff
loc_823ef9:
cmp eax, esi
jge short loc_823f04
mov eax, esi
loc_823eff:
mov dword ptr ds:[unk_c9d420], eax
loc_823f04:
push 4
push eax
call near ptr _calloc
test eax, eax
pop ecx
pop ecx
mov dword ptr ds:[unk_c9c418], eax
jne short loc_823f35
push 4
push esi
mov dword ptr ds:[unk_c9d420], esi
call near ptr _calloc
test eax, eax
pop ecx
pop ecx
mov dword ptr ds:[unk_c9c418], eax
jne short loc_823f35
push 01Ah
pop eax
pop esi
ret
loc_823f35:
xor edx, edx
mov ecx, offset unk_8e2c30
jmp short loc_823f43
loc_823f3e:
mov eax, dword ptr ds:[unk_c9c418]
loc_823f43:
mov dword ptr [edx + eax*1], ecx
add ecx, 020h
add edx, 4
cmp ecx, offset unk_8e2eb0
jl short loc_823f3e
xor ecx, ecx
mov edx, offset unk_8e2c40
loc_823f5b:
mov esi, ecx
mov eax, ecx
and eax, 01Fh
sar esi, 5
mov esi, dword ptr [esi*4 + unk_c9c300]
lea eax, [eax + eax*8]
mov eax, dword ptr [esi + eax*4]
cmp eax, -1
je short loc_823f7b
test eax, eax
jne short loc_823f7e
loc_823f7b:
or dword ptr [edx], 0FFFFFFFFh
loc_823f7e:
add edx, 020h
inc ecx
cmp edx, offset unk_8e2ca0
jl short loc_823f5b
xor eax, eax
pop esi
ret
.text ends
end
