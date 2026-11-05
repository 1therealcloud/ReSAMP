.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __snprintf:near
extern aBool:byte
extern aConst:byte
extern aDouble:byte
extern aFloat:byte
extern aHalf:byte
extern aInt:byte
extern aNull_0:byte
extern aPixelfragment:byte
extern aPixelshader:byte
extern aSS:byte
extern aSSU:byte
extern aSSUxU:byte
extern aSampler:byte
extern aSampler1d:byte
extern aSampler2d:byte
extern aSampler3d:byte
extern aSamplercube:byte
extern aSstructU:byte
extern aString:byte
extern aTexture:byte
extern aTexture1d:byte
extern aTexture2d:byte
extern aTexture3d:byte
extern aTexturecube:byte
extern aU_0:byte
extern aUnknown:byte
extern aVertexfragment:byte
extern aVertexshader:byte
extern aVoid:byte
extern gta_empty_string:byte
extern sub_79270f:near
extern sub_79280e:near
public sub_792945
public loc_79296f
public loc_792991
public loc_7929a1
public loc_7929b4
public loc_7929be
public loc_7929c8
public loc_7929d2
public loc_7929d9
public loc_7929e0
public loc_7929e7
public loc_7929ee
public loc_7929f5
public loc_7929fc
public loc_792a03
public loc_792a0a
public loc_792a11
public loc_792a18
public loc_792a1f
public loc_792a26
public loc_792a2d
public loc_792a34
public loc_792a3b
public loc_792a42
public loc_792a49
public loc_792a50
public loc_792a55
public loc_792a6a
public loc_792a90
public loc_792ab3
public loc_792abb
public loc_792ac4
public loc_792add
public loc_792b08
public loc_792b16
public loc_792b1e
public loc_792b34
public loc_792b43
public loc_792b57
public loc_792b5b
public loc_792b63
public loc_792b74
public loc_792b94
.text segment byte public use32 'CODE'
sub_792945:
push ebp
mov ebp, esp
sub esp, 0104h
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 010h]
test edi, edi
lea eax, [ebp - 0104h]
mov ebx, ecx
mov dword ptr [ebp - 4], eax
jne short loc_79296f
mov dword ptr [ebp - 4], offset aVoid
db 0E9h,0ECh,01h,00h,00h ; jmp 0x792b5b
loc_79296f:
mov eax, dword ptr [edi + 4]
dec eax
db 0Fh,084h,0A5h,01h,00h,00h ; je 0x792b1e
sub eax, 6
db 0Fh,084h,031h,01h,00h,00h ; je 0x792ab3
dec eax
je short loc_792991
mov dword ptr [ebp - 4], offset aUnknown
db 0E9h,0CAh,01h,00h,00h ; jmp 0x792b5b
loc_792991:
test byte ptr [edi + 021h], 2
mov edx, offset aConst
jne short loc_7929a1
mov edx, offset gta_empty_string
loc_7929a1:
mov eax, dword ptr [edi + 014h]
cmp eax, 01Ch
db 0Fh,087h,0A3h,00h,00h,00h ; ja 0x792a50
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x792b94]
dd offset loc_792b94
loc_7929b4:
mov eax, offset aBool
jmp near ptr loc_792a55
loc_7929be:
mov eax, offset aInt
jmp near ptr loc_792a55
loc_7929c8:
mov eax, offset aHalf
jmp near ptr loc_792a55
loc_7929d2:
mov eax, offset aFloat
jmp short loc_792a55
loc_7929d9:
mov eax, offset aDouble
jmp short loc_792a55
loc_7929e0:
mov eax, offset aNull_0
jmp short loc_792a55
loc_7929e7:
mov eax, offset aString
jmp short loc_792a55
loc_7929ee:
mov eax, offset aTexture
jmp short loc_792a55
loc_7929f5:
mov eax, offset aTexture1d
jmp short loc_792a55
loc_7929fc:
mov eax, offset aTexture2d
jmp short loc_792a55
loc_792a03:
mov eax, offset aTexture3d
jmp short loc_792a55
loc_792a0a:
mov eax, offset aTexturecube
jmp short loc_792a55
loc_792a11:
mov eax, offset aSampler
jmp short loc_792a55
loc_792a18:
mov eax, offset aSampler1d
jmp short loc_792a55
loc_792a1f:
mov eax, offset aSampler2d
jmp short loc_792a55
loc_792a26:
mov eax, offset aSampler3d
jmp short loc_792a55
loc_792a2d:
mov eax, offset aSamplercube
jmp short loc_792a55
loc_792a34:
mov eax, offset aPixelshader
jmp short loc_792a55
loc_792a3b:
mov eax, offset aVertexshader
jmp short loc_792a55
loc_792a42:
mov eax, offset aPixelfragment
jmp short loc_792a55
loc_792a49:
mov eax, offset aVertexfragment
jmp short loc_792a55
loc_792a50:
mov eax, offset aUnknown
loc_792a55:
mov ecx, dword ptr [edi + 010h]
dec ecx
je short loc_792a90
dec ecx
je short loc_792a6a
push eax
push edx
push offset aSS
jmp near ptr loc_792b43
loc_792a6a:
push dword ptr [edi + 01Ch]
push dword ptr [edi + 018h]
push eax
push edx
push offset aSSUxU
lea eax, [ebp - 0104h]
push 0FFh
push eax
call near ptr __snprintf
add esp, 01Ch
jmp near ptr loc_792b57
loc_792a90:
push dword ptr [edi + 01Ch]
push eax
push edx
push offset aSSU
lea eax, [ebp - 0104h]
push 0FFh
push eax
call near ptr __snprintf
add esp, 018h
jmp near ptr loc_792b57
loc_792ab3:
cmp dword ptr [edi + 4], 7
mov eax, edi
jne short loc_792ac4
loc_792abb:
mov eax, dword ptr [eax + 010h]
cmp dword ptr [eax + 4], 7
je short loc_792abb
loc_792ac4:
push eax
mov esi, 0FFh
push esi
lea eax, [ebp - 0104h]
push eax
mov ecx, ebx
db 0E8h,06Ch,0FEh,0FFh,0FFh ; call 0x792945
mov ebx, eax
jmp short loc_792b16
loc_792add:
push dword ptr [edi + 014h]
mov ecx, esi
push offset aU_0
sub ecx, ebx
lea eax, [ebp + ebx*1 - 0104h]
push ecx
push eax
call near ptr __snprintf
lea eax, [ebp + ebx*1 - 0104h]
add esp, 010h
and byte ptr [ebp - 5], 0
lea ecx, [eax + 1]
loc_792b08:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_792b08
mov edi, dword ptr [edi + 010h]
sub eax, ecx
add ebx, eax
loc_792b16:
cmp dword ptr [edi + 4], 7
je short loc_792add
jmp short loc_792b5b
loc_792b1e:
push edi
mov ecx, ebx
call near ptr sub_79270f
test eax, eax
mov esi, offset aConst
jne short loc_792b34
mov esi, offset gta_empty_string
loc_792b34:
push edi
mov ecx, ebx
call near ptr sub_79280e
push eax
push esi
push offset aSstructU
loc_792b43:
lea eax, [ebp - 0104h]
push 0FFh
push eax
call near ptr __snprintf
add esp, 014h
loc_792b57:
and byte ptr [ebp - 5], 0
loc_792b5b:
mov esi, dword ptr [ebp - 4]
mov eax, esi
lea edx, [eax + 1]
loc_792b63:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_792b63
sub eax, edx
cmp eax, dword ptr [ebp + 0Ch]
jbe short loc_792b74
mov eax, dword ptr [ebp + 0Ch]
loc_792b74:
mov edx, dword ptr [ebp + 8]
mov ecx, eax
mov ebx, ecx
shr ecx, 2
mov edi, edx
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
and byte ptr [eax + edx*1], 0
pop edi
pop esi
pop ebx
leave
ret 0Ch
loc_792b94:
dd offset loc_7929b4
dd offset loc_7929be
dd offset loc_7929be
dd offset loc_7929be
dd offset loc_7929be
dd offset loc_7929be
dd offset loc_7929be
dd offset loc_7929be
dd offset loc_7929be
dd offset loc_7929d2
dd offset loc_7929c8
dd offset loc_7929d2
dd offset loc_7929d9
dd offset loc_7929e0
dd offset loc_7929e7
dd offset loc_7929ee
dd offset loc_7929f5
dd offset loc_7929fc
dd offset loc_792a03
dd offset loc_792a0a
dd offset loc_792a11
dd offset loc_792a18
dd offset loc_792a1f
dd offset loc_792a26
dd offset loc_792a2d
dd offset loc_792a34
dd offset loc_792a3b
dd offset loc_792a42
dd offset loc_792a49
.text ends
end
