.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_:near
extern _Z8_rwerroriz:near
public __rwPluginRegistryReadDataChunks
public loc_8089d1
public loc_8089fb
public loc_808a07
public loc_808a15
public loc_808a34
public loc_808a3b
public loc_808a53
public loc_808a5a
public loc_808a63
public loc_808a7f
public loc_808aa2
.text segment byte public use32 'CODE'
__rwPluginRegistryReadDataChunks:
sub esp, 010h
lea eax, [esp + 4]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ebx
push esi
mov esi, dword ptr [esp + 020h]
push edi
push eax
push ecx
push 3
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_808aa2
mov eax, dword ptr [esp + 010h]
cmp eax, 034000h
jb near ptr loc_808a7f
cmp eax, 036003h
ja near ptr loc_808a7f
mov eax, dword ptr [esp + 0Ch]
mov edi, dword ptr [esp + 028h]
mov ebx, dword ptr [esp + 020h]
test eax, eax
jbe short loc_808a34
loc_8089d1:
push 0
lea edx, [esp + 028h]
push 0
lea eax, [esp + 030h]
push edx
push eax
push esi
call near ptr _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
add esp, 014h
test eax, eax
je near ptr loc_808aa2
mov eax, dword ptr [ebx + 010h]
test eax, eax
je short loc_808a07
mov ecx, dword ptr [esp + 028h]
loc_8089fb:
cmp dword ptr [eax + 8], ecx
je short loc_808a63
mov eax, dword ptr [eax + 030h]
test eax, eax
jne short loc_8089fb
loc_808a07:
mov eax, dword ptr [esp + 024h]
push eax
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
loc_808a15:
test eax, eax
je near ptr loc_808aa2
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 0Ch]
mov ecx, 0FFFFFFF4h
sub ecx, edx
add eax, ecx
mov dword ptr [esp + 0Ch], eax
jne short loc_8089d1
loc_808a34:
mov esi, dword ptr [ebx + 010h]
test esi, esi
je short loc_808a5a
loc_808a3b:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_808a53
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
push edx
push ecx
push edi
call eax
add esp, 0Ch
test eax, eax
je short loc_808aa2
loc_808a53:
mov esi, dword ptr [esi + 030h]
test esi, esi
jne short loc_808a3b
loc_808a5a:
pop edi
mov eax, ebx
pop esi
pop ebx
add esp, 010h
ret
loc_808a63:
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
je short loc_808a07
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 028h]
push eax
push edi
push edx
push esi
call ecx
add esp, 014h
jmp short loc_808a15
loc_808a7f:
push 080000004h
mov dword ptr [esp + 018h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_808aa2:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
