.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern aNull_0:byte
extern aSm:byte
extern sprintf:near
public _ZN13FxEmitterBP_c12LoadTexturesEP10FxName32_ti
public loc_5c0a6d
public loc_5c0ac1
public loc_5c0b0c
public loc_5c0b59
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c12LoadTexturesEP10FxName32_ti:
sub esp, 040h
push ebx
push ebp
mov ebp, dword ptr [esp + 04Ch]
push ebp
lea eax, [esp + 0Ch]
push offset aSm
push eax
mov ebx, ecx
call near ptr sprintf
lea ecx, [esp + 014h]
push ecx
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 014h
test eax, eax
mov dword ptr [ebx + 0Ch], eax
jne short loc_5c0a6d
push eax
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr [ebx + 0Ch], eax
loc_5c0a6d:
cmp dword ptr [esp + 050h], 065h
jle near ptr loc_5c0b59
push esi
add ebp, 020h
push edi
mov edi, offset aNull_0
mov esi, ebp
mov ecx, 5
xor edx, edx
repe cmpsb
je short loc_5c0ac1
push ebp
lea eax, [esp + 014h]
push offset aSm
push eax
call near ptr sprintf
lea ecx, [esp + 01Ch]
push ecx
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 014h
test eax, eax
mov dword ptr [ebx + 010h], eax
jne short loc_5c0ac1
push eax
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr [ebx + 010h], eax
loc_5c0ac1:
mov ebp, dword ptr [esp + 054h]
add ebp, 040h
mov edi, offset aNull_0
mov esi, ebp
mov ecx, 5
xor edx, edx
repe cmpsb
je short loc_5c0b0c
push ebp
lea eax, [esp + 014h]
push offset aSm
push eax
call near ptr sprintf
lea ecx, [esp + 01Ch]
push ecx
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 014h
test eax, eax
mov dword ptr [ebx + 014h], eax
jne short loc_5c0b0c
push eax
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr [ebx + 014h], eax
loc_5c0b0c:
mov ebp, dword ptr [esp + 054h]
add ebp, 060h
mov edi, offset aNull_0
mov esi, ebp
mov ecx, 5
xor edx, edx
repe cmpsb
pop edi
pop esi
je short loc_5c0b59
push ebp
lea eax, [esp + 0Ch]
push offset aSm
push eax
call near ptr sprintf
lea ecx, [esp + 014h]
push ecx
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 014h
test eax, eax
mov dword ptr [ebx + 018h], eax
jne short loc_5c0b59
push eax
push ebp
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr [ebx + 018h], eax
loc_5c0b59:
pop ebp
mov al, 1
pop ebx
add esp, 040h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
