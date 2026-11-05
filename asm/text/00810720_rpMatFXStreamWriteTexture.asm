.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _RwTextureStreamWrite:near
public __rpMatFXStreamWriteTexture
public loc_81074c
public loc_810765
.text segment byte public use32 'CODE'
__rpMatFXStreamWriteTexture:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
xor eax, eax
lea ecx, [esp + 010h]
test edi, edi
push 4
push ecx
setne al
push esi
mov dword ptr [esp + 01Ch], eax
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_81074c
pop edi
pop esi
ret
loc_81074c:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_810765
push esi
push edi
call near ptr _RwTextureStreamWrite
add esp, 8
test eax, eax
jne short loc_810765
pop edi
pop esi
ret
loc_810765:
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
