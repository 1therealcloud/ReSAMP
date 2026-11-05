.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isalpha:near
extern _isdigit:near
extern _toupper:near
extern aBinormal:byte
extern aBlendindices:byte
extern aBlendweight:byte
extern aColor:byte
extern aDepth:byte
extern aDiffuse:byte
extern aFog:byte
extern aNormal:byte
extern aPosition:byte
extern aPositiont:byte
extern aPsize:byte
extern aSample:byte
extern aSpecular:byte
extern aTangent:byte
extern aTessfactor:byte
extern aTexcoord:byte
extern atoi:near
extern strncmp:near
public ?GetUsageAndIndex@D3DXShader@@YGJPBDPAE1@Z
public loc_76f71c
public loc_76f730
public loc_76f741
public loc_76f745
public loc_76f761
public loc_76f77b
public loc_76f790
public loc_76f799
public loc_76f7a6
public loc_76f7c7
public loc_76f7e4
public loc_76f801
public loc_76f81e
public loc_76f83b
public loc_76f858
public loc_76f875
public loc_76f892
public loc_76f8af
public loc_76f8cc
public loc_76f8e9
public loc_76f91d
public loc_76f937
public loc_76f951
public loc_76f96c
public loc_76f986
public loc_76f988
public loc_76f999
public loc_76f99e
public loc_76f99f
.text segment byte public use32 'CODE'
?GetUsageAndIndex@D3DXShader@@YGJPBDPAE1@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
mov ebx, dword ptr [ebp + 8]
cmp byte ptr [ebx], 0
push esi
mov esi, ebx
je short loc_76f730
loc_76f71c:
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_76f730
inc esi
cmp byte ptr [esi], 0
jne short loc_76f71c
loc_76f730:
cmp byte ptr [esi], 0
je short loc_76f741
push esi
call near ptr atoi
pop ecx
mov byte ptr [ebp - 1], al
jmp short loc_76f745
loc_76f741:
and byte ptr [ebp - 1], 0
loc_76f745:
cmp byte ptr [ebp - 1], 0Fh
jbe short loc_76f761
mov eax, dword ptr [ebp + 0Ch]
and byte ptr [eax], 0
mov eax, dword ptr [ebp + 010h]
or byte ptr [eax], 0FFh
mov eax, 080004005h
jmp near ptr loc_76f99f
loc_76f761:
push edi
mov edi, esi
sub edi, ebx
je near ptr loc_76f999
cmp edi, 014h
ja near ptr loc_76f999
mov al, byte ptr [esi]
test al, al
je short loc_76f799
loc_76f77b:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76f790
inc esi
mov al, byte ptr [esi]
test al, al
jne short loc_76f77b
loc_76f790:
cmp byte ptr [esi], 0
jne near ptr loc_76f999
loc_76f799:
cmp byte ptr [ebx], 0
mov esi, ebx
je short loc_76f7c7
lea ebx, [ebp - 01Ch]
sub ebx, dword ptr [ebp + 8]
loc_76f7a6:
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_76f7c7
movsx eax, byte ptr [esi]
push eax
call near ptr _toupper
mov byte ptr [ebx + esi*1], al
inc esi
cmp byte ptr [esi], 0
pop ecx
jne short loc_76f7a6
loc_76f7c7:
push edi
lea eax, [ebp - 01Ch]
push offset aPosition
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f7e4
xor al, al
jmp near ptr loc_76f988
loc_76f7e4:
push edi
lea eax, [ebp - 01Ch]
push offset aBlendweight
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f801
mov al, 1
jmp near ptr loc_76f988
loc_76f801:
push edi
lea eax, [ebp - 01Ch]
push offset aBlendindices
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f81e
mov al, 2
jmp near ptr loc_76f988
loc_76f81e:
push edi
lea eax, [ebp - 01Ch]
push offset aNormal
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f83b
mov al, 3
jmp near ptr loc_76f988
loc_76f83b:
push edi
lea eax, [ebp - 01Ch]
push offset aPsize
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f858
mov al, 4
jmp near ptr loc_76f988
loc_76f858:
push edi
lea eax, [ebp - 01Ch]
push offset aTexcoord
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f875
mov al, 5
jmp near ptr loc_76f988
loc_76f875:
push edi
lea eax, [ebp - 01Ch]
push offset aTangent
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f892
mov al, 6
jmp near ptr loc_76f988
loc_76f892:
push edi
lea eax, [ebp - 01Ch]
push offset aBinormal
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f8af
mov al, 7
jmp near ptr loc_76f988
loc_76f8af:
push edi
lea eax, [ebp - 01Ch]
push offset aTessfactor
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f8cc
mov al, 8
jmp near ptr loc_76f988
loc_76f8cc:
push edi
lea eax, [ebp - 01Ch]
push offset aPositiont
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f8e9
mov al, 9
jmp near ptr loc_76f988
loc_76f8e9:
push edi
lea eax, [ebp - 01Ch]
push offset aColor
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
je near ptr loc_76f986
push edi
lea eax, [ebp - 01Ch]
push offset aFog
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f91d
mov al, 0Bh
jmp short loc_76f988
loc_76f91d:
push edi
lea eax, [ebp - 01Ch]
push offset aDepth
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f937
mov al, 0Ch
jmp short loc_76f988
loc_76f937:
push edi
lea eax, [ebp - 01Ch]
push offset aSample
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f951
mov al, 0Dh
jmp short loc_76f988
loc_76f951:
push edi
lea eax, [ebp - 01Ch]
push offset aDiffuse
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f96c
and byte ptr [ebp - 1], al
jmp short loc_76f986
loc_76f96c:
push edi
lea eax, [ebp - 01Ch]
push offset aSpecular
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_76f999
mov byte ptr [ebp - 1], 1
loc_76f986:
mov al, 0Ah
loc_76f988:
mov ecx, dword ptr [ebp + 0Ch]
mov byte ptr [ecx], al
mov eax, dword ptr [ebp + 010h]
mov cl, byte ptr [ebp - 1]
mov byte ptr [eax], cl
xor eax, eax
jmp short loc_76f99e
loc_76f999:
mov eax, 080004005h
loc_76f99e:
pop edi
loc_76f99f:
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
