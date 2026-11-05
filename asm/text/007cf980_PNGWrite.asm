.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern sub_7d34f0:near
public PNGWrite
public loc_7cf994
.text segment byte public use32 'CODE'
PNGWrite:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 054h]
test eax, eax
je short loc_7cf994
mov dword ptr [esp + 4], eax
jmp near ptr _Z13RwStreamWriteP8RwStreamPKvj
loc_7cf994:
push 0
push ecx
call near ptr sub_7d34f0
add esp, 8
ret
.text ends
end
