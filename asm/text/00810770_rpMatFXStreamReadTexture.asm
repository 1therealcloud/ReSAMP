.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwErrorGet:near
extern _RwStreamReadInt32:near
extern _Z10RwErrorSetP7RwError:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z19RwTextureStreamReadP8RwStream:near
public __rpMatFXStreamReadTexture
public loc_810791
public loc_8107b1
public loc_8107ff
public loc_810809
.text segment byte public use32 'CODE'
__rpMatFXStreamReadTexture:
sub esp, 8
lea eax, [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 010h]
push 4
push eax
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_810791
pop esi
add esp, 8
ret
loc_810791:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_8107ff
push 0
push 0
push 6
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
jne short loc_8107b1
pop esi
add esp, 8
ret
loc_8107b1:
lea ecx, [esp + 4]
push ecx
call near ptr _RwErrorGet
push esi
call near ptr _Z19RwTextureStreamReadP8RwStream
mov edx, dword ptr [esp + 01Ch]
add esp, 8
test eax, eax
mov dword ptr [edx], eax
jne short loc_810809
lea eax, [esp + 4]
push eax
call near ptr _RwErrorGet
mov eax, dword ptr [esp + 0Ch]
add esp, 4
cmp eax, 080000000h
je short loc_810809
cmp eax, 016h
je short loc_810809
lea ecx, [esp + 4]
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 4
xor eax, eax
pop esi
add esp, 8
ret
loc_8107ff:
mov edx, dword ptr [esp + 014h]
mov dword ptr [edx], 0
loc_810809:
mov eax, esi
pop esi
add esp, 8
ret
.text ends
end
