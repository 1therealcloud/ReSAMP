.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b25ab:near
extern sub_7b3be1:near
public sub_7a67a3
public loc_7a67de
public loc_7a6802
public loc_7a680e
public loc_7a6825
public loc_7a682b
public loc_7a6831
public loc_7a6835
public loc_7a683d
public loc_7a684c
public loc_7a689a
public loc_7a68c5
public loc_7a68d0
public loc_7a68d5
public loc_7a68e3
public loc_7a68ff
public loc_7a6938
public loc_7a693d
.text segment byte public use32 'CODE'
sub_7a67a3:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov eax, dword ptr [edi + 050h]
movzx ebx, byte ptr [edi + 051h]
mov esi, ecx
xor ecx, ecx
and eax, 0FFh
inc ecx
cmp eax, ecx
jne short loc_7a67de
cmp ebx, dword ptr [esi + 06Ch]
jae near ptr loc_7a6938
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [edx], ebx
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [esi + ebx*4 + 012Ch]
jmp short loc_7a6802
loc_7a67de:
cmp eax, 3
jne near ptr loc_7a6938
cmp ebx, 8
jae near ptr loc_7a6938
mov edx, dword ptr [ebp + 0Ch]
lea ecx, [ebx + 2]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esi + ebx*4 + 010Ch]
mov dword ptr [ebp - 8], eax
loc_7a6802:
and dword ptr [ebp + 0Ch], 0
and dword ptr [ebp - 4], 0
test ecx, ecx
jbe short loc_7a683d
loc_7a680e:
mov edx, dword ptr [ebp - 4]
sub edx, 0
je short loc_7a6831
dec edx
je short loc_7a682b
dec edx
je short loc_7a6825
dec edx
jne short loc_7a6835
or byte ptr [ebp + 0Eh], 8
jmp short loc_7a6835
loc_7a6825:
or byte ptr [ebp + 0Eh], 4
jmp short loc_7a6835
loc_7a682b:
or byte ptr [ebp + 0Eh], 2
jmp short loc_7a6835
loc_7a6831:
or byte ptr [ebp + 0Eh], 1
loc_7a6835:
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], ecx
jb short loc_7a680e
loc_7a683d:
cmp eax, 3
jne short loc_7a684c
test byte ptr [edi + 01Bh], 2
je short loc_7a684c
or byte ptr [ebp + 0Eh], 020h
loc_7a684c:
push 0200001Fh
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7a693d
push 080000000h
mov ecx, esi
call near ptr sub_7b25ab
test eax, eax
jl near ptr loc_7a693d
test byte ptr [esi + 034h], 1
je near ptr loc_7a68ff
and dword ptr [ebp - 0Ch], 0
and dword ptr [ebp - 4], 0
or eax, 0FFFFFFFFh
lea edi, [ebp - 01Ch]
stosd
stosd
stosd
stosd
mov edi, dword ptr [esi + 8]
test edi, edi
jbe short loc_7a68d0
mov ecx, dword ptr [esi + 014h]
loc_7a689a:
mov edx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
mov edx, dword ptr [edx]
cmp edx, dword ptr [eax]
jne short loc_7a68c5
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [edx + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_7a68c5
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [edx + 8]
cmp edx, dword ptr [eax + 8]
jne short loc_7a68c5
mov eax, dword ptr [eax + 0Ch]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ebp + eax*4 - 01Ch], edx
loc_7a68c5:
inc dword ptr [ebp - 4]
add ecx, 4
cmp dword ptr [ebp - 4], edi
jb short loc_7a689a
loc_7a68d0:
mov edx, dword ptr [ebp - 0Ch]
xor ecx, ecx
loc_7a68d5:
mov eax, dword ptr [ebp + ecx*4 - 01Ch]
cmp eax, -1
je short loc_7a68e3
mov dword ptr [ebp + edx*4 - 01Ch], eax
inc edx
loc_7a68e3:
inc ecx
cmp ecx, 4
jb short loc_7a68d5
mov eax, dword ptr [esi]
push 1
lea ecx, [ebp + 8]
push ecx
push edx
lea ecx, [ebp - 01Ch]
push ecx
mov ecx, esi
call dword ptr [eax + 060h]
test eax, eax
jl short loc_7a693d
loc_7a68ff:
mov eax, dword ptr [ebp - 8]
push dword ptr [ebp + 0Ch]
mov edx, dword ptr [esi]
mov ecx, eax
or ecx, 0FFFFFFF8h
shl ecx, 014h
and eax, 018h
or ecx, eax
shl ecx, 8
and ebx, 07FFh
or ecx, ebx
push ecx
mov ecx, esi
call dword ptr [edx + 054h]
test eax, eax
jl short loc_7a693d
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a693d
xor eax, eax
jmp short loc_7a693d
loc_7a6938:
mov eax, 080004005h
loc_7a693d:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
