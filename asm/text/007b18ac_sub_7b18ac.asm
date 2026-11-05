.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b0d9c:near
extern unk_86f990:byte
public sub_7b18ac
public loc_7b1904
public loc_7b191a
public loc_7b1935
public loc_7b1972
public loc_7b197b
public loc_7b1983
public loc_7b19af
public loc_7b19d6
public loc_7b19e4
public loc_7b19e8
public loc_7b19f5
public loc_7b19f8
.text segment byte public use32 'CODE'
sub_7b18ac:
push ebp
mov ebp, esp
sub esp, 010h
and dword ptr [ecx + 0F0h], 0
mov edx, dword ptr [ecx + 098h]
mov eax, dword ptr [edx]
push ebx
push esi
mov esi, eax
and esi, 0FF000000h
cmp esi, 025000000h
push edi
jne near ptr loc_7b1983
and eax, 0FFFFFFh
mov esi, eax
mov eax, dword ptr [edx + 8]
mov ebx, dword ptr [eax]
mov edx, dword ptr [ecx + 010h]
mov dword ptr [ebp - 8], esi
lea edi, [eax + esi*4]
mov esi, dword ptr [ecx + 014h]
mov ebx, dword ptr [esi + ebx*4]
mov ebx, dword ptr [ebx]
mov ebx, dword ptr [edx + ebx*4]
test byte ptr [ebx + 4], 080h
je short loc_7b1904
mov edx, eax
mov eax, edi
jmp short loc_7b191a
loc_7b1904:
mov ebx, dword ptr [edi]
mov ebx, dword ptr [esi + ebx*4]
mov ebx, dword ptr [ebx]
mov edx, dword ptr [edx + ebx*4]
test byte ptr [edx + 4], 080h
je near ptr loc_7b19f5
mov edx, edi
loc_7b191a:
and dword ptr [ebp - 010h], 0
cmp dword ptr [ebp - 8], 0
mov dword ptr [ebp - 0Ch], edx
mov edi, 040000h
jbe short loc_7b197b
mov ebx, dword ptr [ebp - 010h]
mov dword ptr [ebp - 4], eax
sub dword ptr [ebp - 4], edx
loc_7b1935:
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + edx*1]
mov eax, dword ptr [esi + eax*4]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_86f990]
fnstsw ax
test ah, 044h
jp near ptr loc_7b19f5
mov eax, dword ptr [edx]
mov eax, dword ptr [esi + eax*4]
mov eax, dword ptr [eax + 020h]
and eax, 0F0000h
cmp eax, 020000h
je short loc_7b1972
test dword ptr [ecx + 090h], edi
jne near ptr loc_7b19f5
loc_7b1972:
inc ebx
add edx, 4
cmp ebx, dword ptr [ebp - 8]
jb short loc_7b1935
loc_7b197b:
push 0
push edi
push dword ptr [ebp - 0Ch]
jmp short loc_7b19e8
loc_7b1983:
cmp esi, 024000000h
jne short loc_7b19f5
mov edx, dword ptr [edx + 8]
and eax, 0FFFFFFh
mov dword ptr [ebp - 010h], eax
lea eax, [edx + eax*4]
mov dword ptr [ebp - 8], 0
mov edi, 040000h
jbe short loc_7b19e4
mov dword ptr [ebp - 4], eax
sub dword ptr [ebp - 4], edx
mov ebx, edx
loc_7b19af:
mov esi, dword ptr [ebx]
mov eax, dword ptr [ebp - 4]
cmp esi, dword ptr [eax + ebx*1]
jne short loc_7b19f5
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + esi*4]
mov eax, dword ptr [eax + 020h]
and eax, 0F0000h
cmp eax, 020000h
je short loc_7b19d6
test dword ptr [ecx + 090h], edi
jne short loc_7b19f5
loc_7b19d6:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
add ebx, 4
cmp eax, dword ptr [ebp - 010h]
jb short loc_7b19af
loc_7b19e4:
push 0
push edi
push edx
loc_7b19e8:
push 020000h
push edi
call near ptr sub_7b0d9c
jmp short loc_7b19f8
loc_7b19f5:
xor eax, eax
inc eax
loc_7b19f8:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
