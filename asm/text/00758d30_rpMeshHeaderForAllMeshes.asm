.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpMeshHeaderForAllMeshes
public loc_758d4d
public loc_758d63
.text segment byte public use32 'CODE'
__rpMeshHeaderForAllMeshes:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
mov eax, dword ptr [ebx + 0Ch]
xor esi, esi
mov si, word ptr [ebx + 4]
push edi
test esi, esi
lea edi, [eax + ebx*1 + 010h]
je short loc_758d63
mov ebp, dword ptr [esp + 01Ch]
loc_758d4d:
push ebp
push ebx
push edi
dec esi
call dword ptr [esp + 024h]
add esp, 0Ch
test eax, eax
je short loc_758d63
add edi, 0Ch
test esi, esi
jne short loc_758d4d
loc_758d63:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
