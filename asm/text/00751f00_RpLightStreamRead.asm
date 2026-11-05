.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z13RpLightCreatei:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern __rwPluginRegistryReadDataChunks:near
extern __rwSqrt:near
extern _lightTKList:byte
extern fOne:byte
public _RpLightStreamRead
public loc_751fda
public loc_751fe1
public loc_752001
public loc_752005
public loc_752027
public loc_75204a
.text segment byte public use32 'CODE'
_RpLightStreamRead:
sub esp, 024h
db 08Dh,044h,024h,00h ; lea eax, [esp]
lea ecx, [esp + 028h]
push ebx
mov ebx, dword ptr [esp + 02Ch]
push esi
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_75204a
mov eax, dword ptr [esp + 8]
cmp eax, 034000h
jb near ptr loc_752027
cmp eax, 036003h
ja near ptr loc_752027
mov edx, dword ptr [esp + 030h]
push edi
mov ecx, 6
xor eax, eax
lea edi, [esp + 018h]
push edx
rep stosd
lea eax, [esp + 01Ch]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 040h]
add esp, 0Ch
cmp eax, ecx
pop edi
jne near ptr loc_75204a
xor ecx, ecx
mov cl, byte ptr [esp + 02Ah]
push ecx
call near ptr _Z13RpLightCreatei
mov esi, eax
add esp, 4
test esi, esi
je near ptr loc_75204a
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 014h], edx
mov eax, dword ptr [esp + 018h]
mov dword ptr [esi + 018h], eax
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 020h], edx
mov eax, dword ptr [esp + 8]
cmp eax, 030300h
jae short loc_751fda
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
fadd dword ptr ds:[fOne]
fdivr dword ptr ds:[fOne]
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr __rwSqrt
fchs
fstp dword ptr [esi + 028h]
add esp, 4
jmp short loc_751fe1
loc_751fda:
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 028h], ecx
loc_751fe1:
fld dword ptr [esi + 018h]
fcomp dword ptr [esi + 01Ch]
fnstsw ax
test ah, 044h
jp short loc_752001
fld dword ptr [esi + 018h]
fcomp dword ptr [esi + 020h]
fnstsw ax
test ah, 044h
jp short loc_752001
mov byte ptr [esi + 3], 1
jmp short loc_752005
loc_752001:
mov byte ptr [esi + 3], 0
loc_752005:
mov dl, byte ptr [esp + 028h]
push esi
push ebx
push offset _lightTKList
mov byte ptr [esi + 2], dl
call near ptr __rwPluginRegistryReadDataChunks
add esp, 0Ch
neg eax
sbb eax, eax
and eax, esi
pop esi
pop ebx
add esp, 024h
ret
loc_752027:
push 080000004h
mov dword ptr [esp + 010h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 014h], eax
lea eax, [esp + 010h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_75204a:
pop esi
xor eax, eax
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
