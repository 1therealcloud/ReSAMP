.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@:near
extern ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z:near
extern _isalpha:near
extern _isdigit:near
extern aBinormal_0:byte
extern aBlendindices_0:byte
extern aBlendweight_0:byte
extern aColor_0:byte
extern aDepth_0:byte
extern aDiffuse_0:byte
extern aFog_0:byte
extern aInputSemanticS:byte
extern aInvalidInputSe:byte
extern aInvalidOutputS:byte
extern aMultiRegisterS:byte
extern aNormal_0:byte
extern aOutputSemant_0:byte
extern aPosition_0:byte
extern aPositiont_0:byte
extern aPsize_0:byte
extern aR_:byte
extern aSample_0:byte
extern aSpecular_0:byte
extern aTangent_0:byte
extern aTexcoord_0:byte
extern atoi:near
extern strcasecmp:near
extern strncpy:near
extern sub_7899a1:near
extern sub_789a10:near
extern unk_8dd090:byte
public sub_7a9d19
public loc_7a9d41
public loc_7a9d48
public loc_7a9d60
public loc_7a9da4
public loc_7a9de6
public loc_7a9de9
public loc_7a9df3
public loc_7a9e0d
public loc_7a9e21
public loc_7a9e31
public loc_7a9e33
public loc_7a9e3c
public loc_7a9e42
public loc_7a9e57
public loc_7a9e61
public loc_7a9e6c
public loc_7a9ea5
public loc_7a9eb0
public loc_7a9ecb
public loc_7a9ee6
public loc_7a9f01
public loc_7a9f1c
public loc_7a9f37
public loc_7a9f52
public loc_7a9f6d
public loc_7a9f9c
public loc_7a9fb4
public loc_7a9fcc
public loc_7a9fe4
public loc_7a9ffa
public loc_7aa000
public loc_7aa026
public loc_7aa04c
public loc_7aa04e
public loc_7aa051
public loc_7aa064
public loc_7aa072
public loc_7aa090
public loc_7aa0b5
public loc_7aa0d6
public loc_7aa0de
public loc_7aa0f6
public loc_7aa112
public loc_7aa12e
public loc_7aa144
public loc_7aa14a
public loc_7aa170
public loc_7aa196
public loc_7aa19b
public loc_7aa1aa
public loc_7aa1bd
public loc_7aa1d8
public loc_7aa1e9
public loc_7aa1ed
public loc_7aa1f0
public loc_7aa1fc
public loc_7aa214
.text segment byte public use32 'CODE'
sub_7a9d19:
push ebp
mov ebp, esp
sub esp, 030h
mov eax, dword ptr [ebp + 8]
push ebx
push esi
push edi
xor esi, esi
mov edi, ecx
xor ebx, ebx
cmp dword ptr [eax + 050h], -1
mov dword ptr [ebp - 8], edi
mov dword ptr [ebp - 4], esi
jne short loc_7a9d41
mov ecx, dword ptr [eax + 04Ch]
cmp ecx, esi
jne short loc_7a9d48
mov dword ptr [eax + 050h], esi
loc_7a9d41:
xor eax, eax
jmp near ptr loc_7aa214
loc_7a9d48:
cmp dword ptr [edi + 0ECh], esi
mov eax, dword ptr [ecx + 018h]
mov dword ptr [ebp - 0Ch], eax
je near ptr loc_7a9df3
lea edx, [eax + 1]
mov dword ptr [ebp - 010h], edx
loc_7a9d60:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_7a9d60
sub eax, dword ptr [ebp - 010h]
cmp eax, 2
jbe near ptr loc_7a9df3
mov eax, offset aR_
mov dx, word ptr [eax]
mov eax, dword ptr [ebp - 0Ch]
cmp dx, word ptr [eax]
jne short loc_7a9df3
mov edx, dword ptr [ebp + 8]
cmp dword ptr [edx + 054h], 4
jbe short loc_7a9da4
push eax
push offset aMultiRegisterS
push 011BFh
push ecx
push edi
call near ptr sub_7899a1
xor esi, esi
add esp, 014h
inc esi
loc_7a9da4:
push dword ptr [ebp - 0Ch]
lea ebx, [edi + 010Ch]
mov ecx, ebx
call near ptr ?GetElement@CFragmentRegisterAllocator@D3DXShader@@QAEPAVCRegisterEntryNode@2@PBD@Z
test eax, eax
jne short loc_7a9de6
push 1
push dword ptr [edi + 0128h]
mov ecx, ebx
push dword ptr [ebp - 0Ch]
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
test eax, eax
jl near ptr loc_7aa214
mov eax, dword ptr [ebp - 8]
mov edi, dword ptr [eax + 0128h]
lea ecx, [edi + 1]
mov dword ptr [eax + 0128h], ecx
jmp short loc_7a9de9
loc_7a9de6:
mov edi, dword ptr [eax + 4]
loc_7a9de9:
mov ebx, 0FFFFh
jmp near ptr loc_7aa1f0
loc_7a9df3:
push 020h
push dword ptr [ecx + 018h]
lea eax, [ebp - 030h]
push eax
call near ptr strncpy
add esp, 0Ch
cmp byte ptr [ebp - 030h], 0
lea esi, [ebp - 030h]
je short loc_7a9e31
loc_7a9e0d:
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_7a9e21
inc esi
cmp byte ptr [esi], 0
jne short loc_7a9e0d
loc_7a9e21:
cmp byte ptr [esi], 0
je short loc_7a9e31
push esi
call near ptr atoi
pop ecx
mov edi, eax
jmp short loc_7a9e33
loc_7a9e31:
xor edi, edi
loc_7a9e33:
cmp byte ptr [esi], 0
je short loc_7a9e3c
and byte ptr [esi], 0
inc esi
loc_7a9e3c:
mov al, byte ptr [esi]
test al, al
je short loc_7a9e61
loc_7a9e42:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_7a9e57
inc esi
mov al, byte ptr [esi]
test al, al
jne short loc_7a9e42
loc_7a9e57:
cmp byte ptr [esi], 0
je short loc_7a9e61
or edi, 0FFFFFFFFh
jmp short loc_7a9e6c
loc_7a9e61:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 054h]
shr eax, 2
add edi, eax
loc_7a9e6c:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 4]
test al, 8
je near ptr loc_7aa0b5
test ah, 1
jne near ptr loc_7aa0b5
lea eax, [ebp - 030h]
push offset aPosition_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9eb0
xor ebx, ebx
inc ebx
loc_7a9ea5:
cmp edi, 010h
sbb esi, esi
inc esi
jmp near ptr loc_7aa051
loc_7a9eb0:
lea eax, [ebp - 030h]
push offset aBlendweight_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9ecb
push 2
jmp near ptr loc_7a9ffa
loc_7a9ecb:
lea eax, [ebp - 030h]
push offset aBlendindices_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9ee6
push 3
jmp near ptr loc_7a9ffa
loc_7a9ee6:
lea eax, [ebp - 030h]
push offset aNormal_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9f01
push 4
jmp near ptr loc_7a9ffa
loc_7a9f01:
lea eax, [ebp - 030h]
push offset aPsize_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9f1c
push 5
jmp near ptr loc_7a9ffa
loc_7a9f1c:
lea eax, [ebp - 030h]
push offset aTexcoord_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9f37
push 6
jmp near ptr loc_7a9ffa
loc_7a9f37:
lea eax, [ebp - 030h]
push offset aTangent_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9f52
push 7
jmp near ptr loc_7a9ffa
loc_7a9f52:
lea eax, [ebp - 030h]
push offset aBinormal_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9f6d
push 8
jmp near ptr loc_7a9ffa
loc_7a9f6d:
lea eax, [ebp - 030h]
push offset aPositiont_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9f9c
cmp edi, 010h
push 0Ah
pop ebx
jae near ptr loc_7aa04e
test edi, edi
je near ptr loc_7aa04e
xor esi, esi
jmp near ptr loc_7aa051
loc_7a9f9c:
lea eax, [ebp - 030h]
push offset aColor_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9fb4
push 0Bh
jmp short loc_7a9ffa
loc_7a9fb4:
lea eax, [ebp - 030h]
push offset aFog_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9fcc
push 0Ch
jmp short loc_7a9ffa
loc_7a9fcc:
lea eax, [ebp - 030h]
push offset aDepth_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a9fe4
push 0Dh
jmp short loc_7a9ffa
loc_7a9fe4:
lea eax, [ebp - 030h]
push offset aSample_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa000
push 0Eh
loc_7a9ffa:
pop ebx
jmp near ptr loc_7a9ea5
loc_7aa000:
lea eax, [ebp - 030h]
push offset aDiffuse_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa026
inc eax
cmp edi, eax
sbb esi, esi
inc esi
push 0Bh
pop ebx
mov dword ptr [ebp - 4], eax
jne short loc_7aa051
xor edi, edi
jmp short loc_7aa051
loc_7aa026:
lea eax, [ebp - 030h]
push offset aSpecular_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa04c
inc eax
cmp edi, eax
sbb esi, esi
inc esi
push 0Bh
pop ebx
mov dword ptr [ebp - 4], eax
jne short loc_7aa051
mov edi, eax
jmp short loc_7aa051
loc_7aa04c:
xor ebx, ebx
loc_7aa04e:
xor esi, esi
inc esi
loc_7aa051:
cmp dword ptr [ebp + 0Ch], 0
je short loc_7aa064
mov eax, dword ptr [ebp + 8]
cmp dword ptr [eax + 0Ch], 0
jne near ptr loc_7aa1e9
loc_7aa064:
test esi, esi
je short loc_7aa090
push edi
lea eax, [ebp - 030h]
push eax
push offset aInvalidInputSe
loc_7aa072:
mov eax, dword ptr [ebp + 8]
push 01196h
push dword ptr [eax + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_7899a1
xor esi, esi
add esp, 018h
inc esi
jmp near ptr loc_7aa1e9
loc_7aa090:
cmp dword ptr [ebp - 4], 0
je near ptr loc_7aa1e9
push edi
push dword ptr [ebx*4 + unk_8dd090]
lea eax, [ebp - 030h]
push eax
push offset aInputSemanticS
push 01261h
jmp near ptr loc_7aa1d8
loc_7aa0b5:
test al, 010h
je near ptr loc_7aa1ed
lea eax, [ebp - 030h]
push offset aPosition_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa0de
xor ebx, ebx
inc ebx
cmp edi, ebx
loc_7aa0d6:
sbb esi, esi
inc esi
jmp near ptr loc_7aa19b
loc_7aa0de:
lea eax, [ebp - 030h]
push offset aPsize_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa0f6
push 5
jmp short loc_7aa144
loc_7aa0f6:
lea eax, [ebp - 030h]
push offset aTexcoord_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa112
push 6
pop ebx
cmp edi, 8
jmp short loc_7aa0d6
loc_7aa112:
lea eax, [ebp - 030h]
push offset aColor_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa12e
push 0Bh
pop ebx
cmp edi, 2
jmp short loc_7aa0d6
loc_7aa12e:
lea eax, [ebp - 030h]
push offset aFog_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa14a
push 0Ch
loc_7aa144:
pop ebx
cmp edi, 1
jmp short loc_7aa0d6
loc_7aa14a:
lea eax, [ebp - 030h]
push offset aDiffuse_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa170
inc eax
cmp edi, eax
sbb esi, esi
inc esi
push 0Bh
pop ebx
mov dword ptr [ebp - 4], eax
jne short loc_7aa19b
xor edi, edi
jmp short loc_7aa19b
loc_7aa170:
lea eax, [ebp - 030h]
push offset aSpecular_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7aa196
inc eax
cmp edi, eax
sbb esi, esi
inc esi
push 0Bh
pop ebx
mov dword ptr [ebp - 4], eax
jne short loc_7aa19b
mov edi, eax
jmp short loc_7aa19b
loc_7aa196:
xor esi, esi
xor ebx, ebx
inc esi
loc_7aa19b:
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
je short loc_7aa1aa
mov ecx, dword ptr [ebp + 8]
cmp dword ptr [ecx + 0Ch], eax
jne short loc_7aa1e9
loc_7aa1aa:
cmp esi, eax
je short loc_7aa1bd
push edi
lea eax, [ebp - 030h]
push eax
push offset aInvalidOutputS
jmp near ptr loc_7aa072
loc_7aa1bd:
cmp dword ptr [ebp - 4], eax
je short loc_7aa1e9
push edi
push dword ptr [ebx*4 + unk_8dd090]
lea eax, [ebp - 030h]
push eax
push offset aOutputSemant_0
push 01262h
loc_7aa1d8:
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_789a10
add esp, 01Ch
loc_7aa1e9:
test ebx, ebx
jne short loc_7aa1f0
loc_7aa1ed:
xor esi, esi
inc esi
loc_7aa1f0:
mov eax, 0FFFFh
cmp edi, eax
jbe short loc_7aa1fc
xor esi, esi
inc esi
loc_7aa1fc:
and ebx, eax
mov eax, dword ptr [ebp + 8]
shl edi, 010h
or edi, ebx
mov dword ptr [eax + 050h], edi
mov eax, esi
neg eax
sbb eax, eax
and eax, 080004005h
loc_7aa214:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
