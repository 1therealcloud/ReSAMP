.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4da830
public loc_4da845
public loc_4da850
public loc_4da858
public loc_4da863
public loc_4da86f
public loc_4da878
public loc_4da883
public loc_4da88f
public loc_4da898
public loc_4da8a3
public loc_4da8af
public loc_4da8b8
public loc_4da8c3
public loc_4da8cf
public loc_4da8d8
public loc_4da8e3
public loc_4da8ef
public loc_4da8f8
public loc_4da903
public loc_4da90f
public loc_4da918
public loc_4da926
public loc_4da938
public loc_4da944
public loc_4da952
public loc_4da964
public loc_4da970
public loc_4da97e
public loc_4da990
public loc_4da99c
public loc_4da9aa
public loc_4da9cb
public loc_4da9d8
public loc_4da9e7
public loc_4da9f6
public loc_4daa05
public loc_4daa14
public loc_4daa23
public loc_4daa32
public loc_4daa41
public loc_4daa44
.text segment byte public use32 'CODE'
sub_4da830:
mov edx, dword ptr [esp + 4]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
xor al, al
xor ebx, ebx
add ecx, 020Ch
loc_4da845:
mov esi, dword ptr [ecx - 4]
cmp esi, edx
jne short loc_4da850
cmp dword ptr [ecx], edi
je short loc_4da858
loc_4da850:
cmp esi, edi
jne short loc_4da863
cmp dword ptr [ecx], edx
jne short loc_4da863
loc_4da858:
mov al, byte ptr [ecx + 0Ch]
cmp al, 2
je near ptr loc_4daa44
loc_4da863:
mov esi, dword ptr [ecx + 010h]
cmp esi, edx
jne short loc_4da86f
cmp dword ptr [ecx + 014h], edi
je short loc_4da878
loc_4da86f:
cmp esi, edi
jne short loc_4da883
cmp dword ptr [ecx + 014h], edx
jne short loc_4da883
loc_4da878:
mov al, byte ptr [ecx + 020h]
cmp al, 2
je near ptr loc_4da9cb
loc_4da883:
mov esi, dword ptr [ecx + 024h]
cmp esi, edx
jne short loc_4da88f
cmp dword ptr [ecx + 028h], edi
je short loc_4da898
loc_4da88f:
cmp esi, edi
jne short loc_4da8a3
cmp dword ptr [ecx + 028h], edx
jne short loc_4da8a3
loc_4da898:
mov al, byte ptr [ecx + 034h]
cmp al, 2
je near ptr loc_4da9d8
loc_4da8a3:
mov esi, dword ptr [ecx + 038h]
cmp esi, edx
jne short loc_4da8af
cmp dword ptr [ecx + 03Ch], edi
je short loc_4da8b8
loc_4da8af:
cmp esi, edi
jne short loc_4da8c3
cmp dword ptr [ecx + 03Ch], edx
jne short loc_4da8c3
loc_4da8b8:
mov al, byte ptr [ecx + 048h]
cmp al, 2
je near ptr loc_4da9e7
loc_4da8c3:
mov esi, dword ptr [ecx + 04Ch]
cmp esi, edx
jne short loc_4da8cf
cmp dword ptr [ecx + 050h], edi
je short loc_4da8d8
loc_4da8cf:
cmp esi, edi
jne short loc_4da8e3
cmp dword ptr [ecx + 050h], edx
jne short loc_4da8e3
loc_4da8d8:
mov al, byte ptr [ecx + 05Ch]
cmp al, 2
je near ptr loc_4da9f6
loc_4da8e3:
mov esi, dword ptr [ecx + 060h]
cmp esi, edx
jne short loc_4da8ef
cmp dword ptr [ecx + 064h], edi
je short loc_4da8f8
loc_4da8ef:
cmp esi, edi
jne short loc_4da903
cmp dword ptr [ecx + 064h], edx
jne short loc_4da903
loc_4da8f8:
mov al, byte ptr [ecx + 070h]
cmp al, 2
je near ptr loc_4daa05
loc_4da903:
mov esi, dword ptr [ecx + 074h]
cmp esi, edx
jne short loc_4da90f
cmp dword ptr [ecx + 078h], edi
je short loc_4da918
loc_4da90f:
cmp esi, edi
jne short loc_4da926
cmp dword ptr [ecx + 078h], edx
jne short loc_4da926
loc_4da918:
mov al, byte ptr [ecx + 084h]
cmp al, 2
je near ptr loc_4daa14
loc_4da926:
mov esi, dword ptr [ecx + 088h]
cmp esi, edx
jne short loc_4da938
cmp dword ptr [ecx + 08Ch], edi
je short loc_4da944
loc_4da938:
cmp esi, edi
jne short loc_4da952
cmp dword ptr [ecx + 08Ch], edx
jne short loc_4da952
loc_4da944:
mov al, byte ptr [ecx + 098h]
cmp al, 2
je near ptr loc_4daa23
loc_4da952:
mov esi, dword ptr [ecx + 09Ch]
cmp esi, edx
jne short loc_4da964
cmp dword ptr [ecx + 0A0h], edi
je short loc_4da970
loc_4da964:
cmp esi, edi
jne short loc_4da97e
cmp dword ptr [ecx + 0A0h], edx
jne short loc_4da97e
loc_4da970:
mov al, byte ptr [ecx + 0ACh]
cmp al, 2
je near ptr loc_4daa32
loc_4da97e:
mov esi, dword ptr [ecx + 0B0h]
cmp esi, edx
jne short loc_4da990
cmp dword ptr [ecx + 0B4h], edi
je short loc_4da99c
loc_4da990:
cmp esi, edi
jne short loc_4da9aa
cmp dword ptr [ecx + 0B4h], edx
jne short loc_4da9aa
loc_4da99c:
mov al, byte ptr [ecx + 0C0h]
cmp al, 2
je near ptr loc_4daa41
loc_4da9aa:
add ebx, 0Ah
add ecx, 0C8h
cmp ebx, 012Ch
jl near ptr loc_4da845
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4da9cb:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
inc ebx
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4da9d8:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
add ebx, 2
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4da9e7:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
add ebx, 3
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4da9f6:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
add ebx, 4
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4daa05:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
add ebx, 5
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4daa14:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
add ebx, 6
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4daa23:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
add ebx, 7
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4daa32:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
add ebx, 8
mov dword ptr [ecx], ebx
pop ebx
ret 014h
loc_4daa41:
add ebx, 9
loc_4daa44:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
mov dword ptr [ecx], ebx
pop ebx
ret 014h
.text ends
end
