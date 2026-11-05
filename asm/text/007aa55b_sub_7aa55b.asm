.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
extern sub_7b4819:near
public sub_7aa55b
public loc_7aa57f
public loc_7aa5e9
public loc_7aa5f6
public loc_7aa61d
public loc_7aa620
public loc_7aa639
public loc_7aa686
public loc_7aa6c5
public loc_7aa6c8
public loc_7aa714
public loc_7aa723
public loc_7aa731
public loc_7aa769
public loc_7aa797
public loc_7aa7de
public loc_7aa7e9
public loc_7aa7f5
public loc_7aa807
public loc_7aa814
public loc_7aa816
public loc_7aa818
.text segment byte public use32 'CODE'
sub_7aa55b:
push ebp
mov ebp, esp
sub esp, 028h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0200h
jb short loc_7aa57f
push 013h
call near ptr sub_7b4819
jmp near ptr loc_7aa818
loc_7aa57f:
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 0Ch]
push ebx
push edi
xor edi, edi
cmp ecx, dword ptr [eax + 4]
mov dword ptr [ebp - 014h], edi
jbe near ptr loc_7aa61d
mov eax, dword ptr [esi]
push edi
push edi
push 4
lea ecx, [ebp - 028h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, edi
jl near ptr loc_7aa816
mov eax, dword ptr [esi + 098h]
push edi
push edi
push edi
push 1
push edi
push edi
push dword ptr [eax + 8]
lea eax, [ebp - 024h]
push 1
push eax
push 04Eh
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl near ptr loc_7aa816
mov eax, dword ptr [esi + 098h]
xor ecx, ecx
cmp dword ptr [eax + 0Ch], edi
jbe short loc_7aa5f6
loc_7aa5e9:
mov edx, dword ptr [ebp - 024h]
mov dword ptr [ebp + ecx*4 - 028h], edx
inc ecx
cmp ecx, dword ptr [eax + 0Ch]
jb short loc_7aa5e9
loc_7aa5f6:
mov ecx, dword ptr [eax + 0Ch]
push edi
push edi
push edi
push ecx
push edi
push edi
lea edx, [ebp - 028h]
push edx
push ecx
push dword ptr [eax + 010h]
mov ecx, esi
push 1
call near ptr sub_7b3d6d
cmp eax, edi
jge near ptr loc_7aa814
jmp near ptr loc_7aa816
loc_7aa61d:
mov dword ptr [ebp - 010h], edi
loc_7aa620:
cmp ecx, edi
mov dword ptr [ebp - 4], edi
jbe near ptr loc_7aa807
mov dword ptr [ebp - 0Ch], 1
mov dword ptr [ebp - 8], 2
loc_7aa639:
mov ecx, dword ptr [ebp - 4]
mov edx, dword ptr [eax + 010h]
shl ecx, 2
add ecx, edx
mov edx, dword ptr [esi + 014h]
mov ebx, dword ptr [ecx]
mov edx, dword ptr [edx + ebx*4]
mov edx, dword ptr [edx + 0Ch]
cmp edx, 1
mov dword ptr [ebp - 018h], edx
jne short loc_7aa686
mov edx, dword ptr [eax + 0Ch]
cmp dword ptr [ebp - 8], edx
jae short loc_7aa686
cmp dword ptr [ebp - 010h], 1
jne near ptr loc_7aa723
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [ebp - 4]
push edi
push edi
push edi
push 1
push edi
push edi
shl eax, 2
add edx, eax
push edx
push 1
push ecx
push 04Eh
jmp near ptr loc_7aa714
loc_7aa686:
mov edx, dword ptr [eax + 0Ch]
cmp dword ptr [ebp - 0Ch], edx
jb near ptr loc_7aa731
cmp dword ptr [ebp - 010h], edi
jne near ptr loc_7aa723
cmp dword ptr [ebp - 014h], edi
jne short loc_7aa6c5
mov eax, dword ptr [esi]
push edi
push edi
push 4
lea ecx, [ebp - 028h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, edi
jl near ptr loc_7aa816
xor ebx, ebx
inc ebx
mov dword ptr [ebp - 014h], ebx
jmp short loc_7aa6c8
loc_7aa6c5:
xor ebx, ebx
inc ebx
loc_7aa6c8:
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [ebp - 4]
push edi
push edi
push edi
push ebx
push edi
push edi
shl eax, 2
add ecx, eax
push ecx
push ebx
lea eax, [ebp - 024h]
push eax
push 04Eh
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl near ptr loc_7aa816
push edi
push edi
push edi
push ebx
push edi
push edi
lea eax, [ebp - 024h]
push eax
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [ebp - 4]
shl eax, 2
push ebx
add ecx, eax
push ecx
push ebx
loc_7aa714:
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl near ptr loc_7aa816
loc_7aa723:
inc dword ptr [ebp - 4]
inc dword ptr [ebp - 8]
inc dword ptr [ebp - 0Ch]
jmp near ptr loc_7aa7f5
loc_7aa731:
cmp dword ptr [ebp - 018h], edi
jne short loc_7aa769
mov ebx, dword ptr [ecx + 4]
mov edx, dword ptr [esi + 014h]
mov edx, dword ptr [edx + ebx*4]
cmp dword ptr [edx + 0Ch], 1
jne short loc_7aa769
cmp dword ptr [ebp - 010h], 1
jne near ptr loc_7aa7e9
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [ebp - 4]
push edi
push edi
push edi
push 2
push edi
push edi
shl eax, 2
add edx, eax
push edx
push 2
push ecx
push 013h
jmp short loc_7aa7de
loc_7aa769:
cmp dword ptr [ebp - 010h], edi
jne short loc_7aa7e9
cmp dword ptr [ebp - 014h], edi
jne short loc_7aa797
mov eax, dword ptr [esi]
push edi
push edi
push 4
lea ecx, [ebp - 028h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, edi
jl near ptr loc_7aa816
mov dword ptr [ebp - 014h], 1
loc_7aa797:
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 8]
mov ebx, dword ptr [ebp - 4]
push edi
push edi
push edi
push 2
push edi
push edi
shl ebx, 2
add eax, ebx
push eax
push 2
lea eax, [ebp - 028h]
push eax
push 013h
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl short loc_7aa816
push edi
push edi
push edi
push 2
push edi
push edi
lea eax, [ebp - 028h]
push eax
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 010h]
push 2
add eax, ebx
push eax
push 1
loc_7aa7de:
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl short loc_7aa816
loc_7aa7e9:
add dword ptr [ebp - 8], 2
add dword ptr [ebp - 4], 2
add dword ptr [ebp - 0Ch], 2
loc_7aa7f5:
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 0Ch]
cmp dword ptr [ebp - 4], ecx
jb near ptr loc_7aa639
loc_7aa807:
inc dword ptr [ebp - 010h]
cmp dword ptr [ebp - 010h], 2
jb near ptr loc_7aa620
loc_7aa814:
xor eax, eax
loc_7aa816:
pop edi
pop ebx
loc_7aa818:
pop esi
leave
ret
.text ends
end
