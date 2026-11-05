.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern _anisotTextureOffset:byte
public _anisotRead
public loc_74909d
.text segment byte public use32 'CODE'
_anisotRead:
mov eax, dword ptr [esp + 8]
push esi
cmp eax, 4
push edi
jne short loc_74909d
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_74909d
mov esi, dword ptr [esp + 0Ch]
lea eax, [esp + 010h]
push 4
push eax
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je short loc_74909d
mov edx, dword ptr ds:[_anisotTextureOffset]
mov cl, byte ptr [esp + 010h]
mov eax, esi
mov byte ptr [edx + edi*1], cl
pop edi
pop esi
ret
loc_74909d:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
