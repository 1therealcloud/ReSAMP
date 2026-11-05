.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern __imp__MultiByteToWideChar@24:byte
public ___mbtowc_mt
public loc_833832
public loc_833834
public loc_833839
public loc_83384f
public loc_833854
public loc_83388b
public loc_833898
public loc_83389d
public loc_8338bb
.text segment byte public use32 'CODE'
___mbtowc_mt:
push ebp
mov ebp, esp
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 010h]
xor ebx, ebx
cmp edi, ebx
je short loc_833832
cmp dword ptr [ebp + 014h], ebx
je short loc_833832
mov al, byte ptr [edi]
db 03Ah,0C3h ; cmp al, bl
jne short loc_833839
mov eax, dword ptr [ebp + 0Ch]
cmp eax, ebx
je short loc_833832
mov word ptr [eax], bx
loc_833832:
xor eax, eax
loc_833834:
pop edi
pop esi
pop ebx
pop ebp
ret
loc_833839:
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi + 014h], ebx
jne short loc_833854
mov ecx, dword ptr [ebp + 0Ch]
cmp ecx, ebx
je short loc_83384f
movzx ax, al
mov word ptr [ecx], ax
loc_83384f:
xor eax, eax
inc eax
jmp short loc_833834
loc_833854:
mov ecx, dword ptr [esi + 048h]
movzx eax, al
test byte ptr [ecx + eax*2 + 1], 080h
je short loc_83389d
mov eax, dword ptr [esi + 028h]
cmp eax, 1
jle short loc_83388b
cmp dword ptr [ebp + 014h], eax
jl short loc_83388b
xor ecx, ecx
cmp dword ptr [ebp + 0Ch], ebx
setne cl
push ecx
push dword ptr [ebp + 0Ch]
push eax
push edi
push 9
push dword ptr [esi + 4]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
test eax, eax
jne short loc_833898
loc_83388b:
mov eax, dword ptr [ebp + 014h]
cmp eax, dword ptr [esi + 028h]
jb short loc_8338bb
cmp byte ptr [edi + 1], bl
je short loc_8338bb
loc_833898:
mov eax, dword ptr [esi + 028h]
jmp short loc_833834
loc_83389d:
xor eax, eax
cmp dword ptr [ebp + 0Ch], ebx
setne al
push eax
push dword ptr [ebp + 0Ch]
push 1
push edi
push 9
push dword ptr [esi + 4]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
test eax, eax
jne short loc_83384f
loc_8338bb:
call near ptr __errno
mov dword ptr [eax], 02Ah
or eax, 0FFFFFFFFh
jmp near ptr loc_833834
.text ends
end
