.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_:near
extern _Z8_rwerroriz:near
public _Z17RwStreamFindChunkP8RwStreamjPjS1_
public loc_7ed2fb
public loc_7ed337
public loc_7ed366
public loc_7ed36e
public loc_7ed3a1
public loc_7ed3af
public loc_7ed3b9
.text segment byte public use32 'CODE'
_Z17RwStreamFindChunkP8RwStreamjPjS1_:
sub esp, 0Ch
lea eax, [esp + 4]
lea ecx, [esp + 010h]
db 08Dh,054h,024h,00h ; lea edx, [esp]
push esi
mov esi, dword ptr [esp + 014h]
push edi
push 0
push eax
push ecx
push edx
push esi
call near ptr _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
add esp, 014h
test eax, eax
je short loc_7ed366
mov edi, dword ptr [esp + 01Ch]
loc_7ed2fb:
cmp dword ptr [esp + 8], edi
je short loc_7ed337
mov eax, dword ptr [esp + 018h]
push eax
push esi
call near ptr _Z12RwStreamSkipP8RwStreamj
add esp, 8
test eax, eax
je short loc_7ed366
lea ecx, [esp + 0Ch]
push 0
lea edx, [esp + 01Ch]
push ecx
lea eax, [esp + 010h]
push edx
push eax
push esi
call near ptr _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
add esp, 014h
test eax, eax
jne short loc_7ed2fb
pop edi
pop esi
add esp, 0Ch
ret
loc_7ed337:
mov ecx, dword ptr [esp + 0Ch]
cmp ecx, 034000h
jae short loc_7ed36e
push 080000004h
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_7ed366:
pop edi
xor eax, eax
pop esi
add esp, 0Ch
ret
loc_7ed36e:
cmp ecx, 036003h
jbe short loc_7ed3a1
push 080000004h
mov dword ptr [esp + 010h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 010h]
mov dword ptr [esp + 014h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
add esp, 0Ch
ret
loc_7ed3a1:
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_7ed3af
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax], edx
loc_7ed3af:
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_7ed3b9
mov dword ptr [eax], ecx
loc_7ed3b9:
pop edi
mov eax, 1
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
