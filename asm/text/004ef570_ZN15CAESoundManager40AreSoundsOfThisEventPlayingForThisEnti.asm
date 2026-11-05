.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
public loc_4ef581
public loc_4ef5a6
public loc_4ef5bc
.text segment byte public use32 'CODE'
_ZN15CAESoundManager40AreSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov di, word ptr [esp + 014h]
xor bl, bl
xor edx, edx
loc_4ef581:
movsx eax, dx
imul eax, eax, 074h
add eax, ecx
cmp word ptr [eax + 05Ch], 0
je short loc_4ef5a6
movsx ebp, di
cmp dword ptr [eax + 010h], ebp
jne short loc_4ef5a6
cmp dword ptr [eax + 8], esi
jne short loc_4ef5a6
cmp word ptr [eax + 062h], 0
jne short loc_4ef5bc
mov bl, 1
loc_4ef5a6:
inc edx
cmp dx, 012Ch
jl short loc_4ef581
pop edi
pop esi
xor eax, eax
test bl, bl
pop ebp
setne al
pop ebx
ret 8
loc_4ef5bc:
pop edi
pop esi
pop ebp
mov ax, 2
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
